# clockmmu.py
from mmu import MMU

class ClockMMU(MMU):
    def __init__(self, frames: int):
        # Statistics
        self.capacity = frames
        self.debug = False
        self.disk_reads = 0
        self.disk_writes = 0
        self.page_faults = 0
        # State: each frame meta = {"page": int, "dirty": bool, "ref": int}
        self.frames = []
        self.pos = {}   # page -> index
        self.hand = 0   # clock pointer

    # ---- Debug switch ----
    def set_debug(self):  self.debug = True
    def reset_debug(self): self.debug = False
    def _dprint(self, *args):
        if self.debug: print(*args)

    def _advance(self):
        self.hand = (self.hand + 1) % self.capacity

    def _hit(self, idx: int, is_write: bool):
        fr = self.frames[idx]
        fr["ref"] = 1
        if is_write:
            fr["dirty"] = True
        self._dprint(f"hit page={fr['page']} write={is_write} dirty={fr['dirty']} ref=1")

    def _find_victim_idx(self):
        # Find the first frame with ref==0; when encountering ref==1, clear it and continue
        while True:
            fr = self.frames[self.hand]
            if fr["ref"] == 0:
                vidx = self.hand
                self._advance()
                return vidx
            fr["ref"] = 0
            self._advance()

    def _install_at(self, idx: int, page: int, is_write: bool):
        meta = {"page": page, "dirty": False, "ref": 1}
        if is_write:
            meta["dirty"] = True
        self.frames[idx] = meta
        self.pos[page] = idx
        self._dprint(f"load page={page} at frame={idx} dirty={meta['dirty']} ref=1")

    def _bring_in(self, page: int, is_write: bool):
        self.page_faults += 1
        self.disk_reads  += 1
        if len(self.frames) < self.capacity:
            meta = {"page": page, "dirty": False, "ref": 1}
            if is_write:
                meta["dirty"] = True
            self.frames.append(meta)
            self.pos[page] = len(self.frames) - 1
            self._dprint(f"load page={page} into free frame dirty={meta['dirty']} ref=1")
            return
        victim_idx = self._find_victim_idx()
        victim = self.frames[victim_idx]
        if victim["dirty"]:
            self.disk_writes += 1
            self._dprint(f"evict page={victim['page']} (dirty -> write back)")
        else:
            self._dprint(f"evict page={victim['page']} (clean)")
        del self.pos[victim["page"]]
        self._install_at(victim_idx, page, is_write)

    def _access(self, page: int, is_write: bool):
        idx = self.pos.get(page)
        if idx is not None:
            self._hit(idx, is_write)
        else:
            self._bring_in(page, is_write)

    # ---- External interface ----
    def read_memory(self, page_number: int):  self._access(page_number, False)
    def write_memory(self, page_number: int): self._access(page_number, True)

    # ---- Statistics interface ----
    def get_total_disk_reads(self) -> int:   return self.disk_reads
    def get_total_disk_writes(self) -> int:  return self.disk_writes
    def get_total_page_faults(self) -> int:  return self.page_faults

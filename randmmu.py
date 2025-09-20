# randmmu.py
import random
from mmu import MMU

class RandMMU(MMU):
    def __init__(self, frames: int):
        # 统计
        self.capacity = frames
        self.debug = False
        self.disk_reads = 0
        self.disk_writes = 0
        self.page_faults = 0
        # 状态
        self.frames = []          # list[{"page": int, "dirty": bool}]
        self.pos = {}             # page -> index in self.frames
        # 可选：固定随机种子，便于复现实验
        # random.seed(0)

    # ---- 调试开关 ----
    def set_debug(self):  self.debug = True
    def reset_debug(self): self.debug = False
    def _dprint(self, *args):
        if self.debug: print(*args)

    def _access(self, page_number: int, is_write: bool):
        idx = self.pos.get(page_number)
        if idx is not None:
            # 命中
            if is_write:
                self.frames[idx]["dirty"] = True
            self._dprint(f"hit page={page_number} write={is_write} dirty={self.frames[idx]['dirty']}")
            return

        # 缺页：读入 +1
        self.page_faults += 1
        self.disk_reads  += 1
        newf = {"page": page_number, "dirty": False}
        if is_write:
            newf["dirty"] = True

        if len(self.frames) < self.capacity:
            self.frames.append(newf)
            self.pos[page_number] = len(self.frames) - 1
            self._dprint(f"load page={page_number} into free frame dirty={newf['dirty']}")
            return

        # 随机淘汰
        victim_idx = random.randrange(0, self.capacity)
        victim = self.frames[victim_idx]
        if victim["dirty"]:
            self.disk_writes += 1
            self._dprint(f"evict page={victim['page']} (dirty -> write back)")
        else:
            self._dprint(f"evict page={victim['page']} (clean)")
        del self.pos[victim["page"]]
        self.frames[victim_idx] = newf
        self.pos[page_number] = victim_idx
        self._dprint(f"load page={page_number} at frame={victim_idx} dirty={newf['dirty']}")

    # ---- 对外接口 ----
    def read_memory(self, page_number: int):  self._access(page_number, False)
    def write_memory(self, page_number: int): self._access(page_number, True)

    # ---- 统计接口 ----
    def get_total_disk_reads(self) -> int:   return self.disk_reads
    def get_total_disk_writes(self) -> int:  return self.disk_writes
    def get_total_page_faults(self) -> int:  return self.page_faults

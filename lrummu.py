# lrummu.py
from collections import OrderedDict
from mmu import MMU

class LruMMU(MMU):
    def __init__(self, frames: int):
        # 统计
        self.capacity = frames
        self.debug = False
        self.disk_reads = 0
        self.disk_writes = 0
        self.page_faults = 0
        # LRU 状态：od[page] = {"dirty": bool}
        self.od = OrderedDict()

    # ---- 调试开关 ----
    def set_debug(self):  self.debug = True
    def reset_debug(self): self.debug = False
    def _dprint(self, *args):
        if self.debug: print(*args)

    # ---- 核心逻辑 ----
    def _hit(self, page: int, is_write: bool):
        if is_write:
            self.od[page]["dirty"] = True
        self.od.move_to_end(page, last=True)  # 最近使用
        self._dprint(f"hit page={page} write={is_write} dirty={self.od[page]['dirty']}")

    def _evict_if_full(self):
        if len(self.od) < self.capacity:
            return
        victim_page, meta = self.od.popitem(last=False)  # 最久未用
        if meta["dirty"]:
            self.disk_writes += 1
            self._dprint(f"evict page={victim_page} (dirty -> write back)")
        else:
            self._dprint(f"evict page={victim_page} (clean)")

    def _bring_in(self, page: int, is_write: bool):
        self.page_faults += 1
        self.disk_reads  += 1
        self._evict_if_full()
        # 加载时 dirty=0；若此次是写，再置 1
        self.od[page] = {"dirty": False}
        if is_write:
            self.od[page]["dirty"] = True
        self.od.move_to_end(page, last=True)
        self._dprint(f"load page={page} dirty={self.od[page]['dirty']}")

    def _access(self, page: int, is_write: bool):
        if page in self.od:
            self._hit(page, is_write)
        else:
            self._bring_in(page, is_write)

    # ---- 对外接口 ----
    def read_memory(self, page_number: int):  self._access(page_number, False)
    def write_memory(self, page_number: int): self._access(page_number, True)

    # ---- 统计接口 ----
    def get_total_disk_reads(self) -> int:   return self.disk_reads
    def get_total_disk_writes(self) -> int:  return self.disk_writes
    def get_total_page_faults(self) -> int:  return self.page_faults

#!/usr/bin/env python3
# At login X keyboard focus can end up on "None", so i3 shortcuts are dead until an app opens.
# Hand focus to the root window (where i3's key grabs live) if nothing has it. Logs what it saw.
import time, os
from Xlib import display, X
d = display.Display(); root = d.screen().root
log = os.path.expanduser("~/.cache/i3-fix-focus.log")
for _ in range(10):                      # check for ~10 s after login
    f = d.get_input_focus().focus
    fid = f if isinstance(f, int) else f.id
    if fid in (X.NONE, X.PointerRoot) or fid == 0:
        d.set_input_focus(root, X.RevertToPointerRoot, X.CurrentTime); d.sync()
        open(log, "a").write(f"{time.ctime()}: focus was {fid}, reset to root\n")
    time.sleep(1)
open(log, "a").write(f"{time.ctime()}: done\n")

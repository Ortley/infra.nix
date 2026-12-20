import os
import select
import struct
import time
import subprocess

UPDATE_INTERVAL = 1.0 / 60.0
KEY_POWER = 116

FORMAT = "llHHi"
SIZE = struct.calcsize(FORMAT)

APP_ICON = "@appIcon@"
NOTIFY_SEND = "@notifySend@"
INPUT_DEVICE = "@inputDevice@"
SHUTDOWN_TIME = @shutdownTime@

def send_notification(time: int = -1, nid: int = -1, title: str = "Shutting down..."):
    args = [ NOTIFY_SEND, title, "--transient", f"--app-icon={APP_ICON}" ]
    if time != -1:
        args.append(f"--hint=int:value:{time}")
    if nid == -1:
        args.append("--print-id")
        proc = subprocess.Popen(args, stdout=subprocess.PIPE)
        out = proc.stdout.read()
        return int(out)
    else:
        args.append(f"--replace-id={nid}")
        subprocess.run(args)

is_pressed = False
nid = -1
start = None

f = os.open( INPUT_DEVICE, os.O_RDONLY | os.O_NONBLOCK)
while True:
    timeout = UPDATE_INTERVAL if is_pressed else None
    select.select([f], [], [], timeout)

    # Drain pending events
    while True:
        try:
            data = os.read(f, SIZE)
        except BlockingIOError:
            break
        if len(data) < SIZE:
            break

        unpacked = struct.unpack(FORMAT, data)
        #print(unpacked)
        key, value = unpacked[3], unpacked[4]

        if key != KEY_POWER:
            continue

        if value == 0 and is_pressed:
            is_pressed = False
            send_notification(0, nid, "Shutdown cancelled")
        elif value != 0 and not is_pressed:
            is_pressed = True
            start = time.monotonic()
            if nid == -1:
                nid = send_notification(0)
            else:
                send_notification(0, nid)

    if is_pressed:
        elapsed = time.monotonic() - start
        send_notification(int(100 * elapsed / SHUTDOWN_TIME), nid)


# Device

The program that runs on the Raspberry Pi.

Everything below runs in the **Device** dev container, which opens this folder, `device/`: all
paths are relative to it.

> [!TIP]
> Throughout this guide, VS Code tasks are run via `Ctrl+Shift+P` → **Tasks: Run Task**.

---

## Local build

**VS Code task:** `Local: Build` (`Ctrl+Shift+B`)

```bash
cmake --preset debug && cmake --build --preset debug
```

**Debug with breakpoints:**

**VS Code launch config:** `Local: Debug` (`F5`) — builds automatically and launches under GDB.

---

## Raspberry Pi

### One-time setup

1. Set your Pi's details in `.env`, created from `.env.sample` on the first container start and
   never committed, then reopen the container (**Dev Containers: Reopen in Container**):

   ```bash
   PI_HOST=<Pi IP address>
   PI_USER=<your username on the Pi>
   PI_PASSWORD=<your Pi password>
   PI_PORT=22
   ```

2. Install your SSH key on the Pi: **VS Code task:** `Pi init: 1. SSH key`
   (`tools/pi/init/01-setup-ssh.sh`).

3. Set up the Pi (safe to run again): **VS Code task:** `Pi init: 2. Bootstrap`
   (`tools/pi/init/02-bootstrap.sh`). It installs libgpiod, lets your user switch the LEDs and
   enables the DHT22 driver. Reboot the Pi if it asks.

### Deploy and run

The Pi is arm64, so it needs its own build of your program: the dev container's `build/debug/`
does not run there. Set `APP` (your executable's name) and `DEFAULT_BIN` (where your Pi build puts
it) at the top of `tools/pi/deploy.sh`, and the same `APP` in `tools/pi/run.sh`.

**VS Code task:** `Pi: Run` — deploys and runs

```bash
tools/pi/deploy.sh
tools/pi/run.sh   # Ctrl+C stops it
```

**VS Code task:** `Pi: Deploy` — without running

```bash
tools/pi/deploy.sh                    # DEFAULT_BIN
tools/pi/deploy.sh <path to binary>   # or another build
```

Deploy copies the program, and `config/` if you have one, to `~/apps/<APP>/` on the Pi.

### Shell

**VS Code task:** `Pi: SSH`

```bash
tools/pi/connect.sh
```

---

## Utilities

### Clean build directories

Useful when builds get into a broken state:

**VS Code task:** `Clean all build directories`

```bash
rm -rf build/
```

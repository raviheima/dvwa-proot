# DVWA Termux

A modified version of the official DVWA Dockerfile tailored for easily installation  of [DVWA](https://github.com/digininja/DVWA) on Android with Termux.

> To reduce the security risks associated with installing it,  
> the web server is configured to listen only on the loopback address, preventing access over other network interfaces such as Wi-Fi or cellular network.

### Motivation

I'm writing detailed explanations of [DVWA vulnerabilities](https://raviheima.me/tags/dvwa-series) along with source code analysis. This setup lets me continue that on my phone and it also makes it easy for others (including people without a PC) to run DVWA and follow along with the write-ups.

## Installation

### Recommended (pre-built)

```bash
pkg update && pkg install proot-distro
proot-distro install raviheima/dvwa-termux
```

### Alternative (build from source)

```bash
pkg update && pkg install proot-distro git
git clone https://github.com/raviheima/dvwa-termux.git
cd dvwa-termux
proot-distro build --install-as dvwa-termux .
```

## Usage

```bash
# Run
proot-distro run --isolated dvwa-termux

# Login to interactive shell
proot-distro login --isolated dvwa-termux

# isolated keeps your Termux home and storage hidden from the container

# Uninstall
proot-distro remove dvwa-termux
```

## Notes

The server uses the first available port out of 80, 8080 and 8000.
Check the terminal output for the port in use.

![screenshot](./docs/com.termux.jpg)

## Known Limitations

On some Android Go devices, Termux may be frozen when running in the background, so DVWA pages won't load.

## Disclaimer

DVWA is intentionally vulnerable. Use it only for learning, stop the server with Ctrl+C when you're done and don't expose it to a network or install it on a live server. You are responsible for how you use it.

## Contributing

Pull requests may be welcome, but not all will be merged. Please open an issue first to discuss major changes.

## License


Modified from [DVWA](https://github.com/digininja/DVWA) © DVWA contributors. Changes © 2026 raviheima. [GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.html)

<p align="center">
  <img src="https://img.shields.io/badge/Linux-VPS-0f1115?style=for-the-badge&logo=linux&logoColor=white" />
  <img src="https://img.shields.io/badge/Ookla-Speedtest-0f1115?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Install-One%20Line-0f1115?style=for-the-badge&logo=gnubash&logoColor=white" />
</p>

<h1 align="center">Speedtest</h1>

<p align="center">
  Minimal one-line installer for the official <b>Ookla Speedtest CLI</b> on Linux VPS.
</p>

<p align="center">
  Fast setup. Clean command. Ready to use.
</p>

---

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/ziflazz-sketch/Speedtest/main/install_speedtest.sh | bash
```

For non-root users:

```bash
curl -fsSL https://raw.githubusercontent.com/ziflazz-sketch/Speedtest/main/install_speedtest.sh | sudo bash
```

---

## Command

```bash
speedtest
```

---

## Run

```bash
speedtest --accept-license --accept-gdpr
```

Pretty JSON output:

```bash
speedtest --accept-license --accept-gdpr -f json-pretty
```

Compact JSON output:

```bash
speedtest --accept-license --accept-gdpr -f json
```

---

## Result URL

A successful run includes a shareable result URL, for example:

```text
Result URL: https://www.speedtest.net/result/c/ee4c3d6b-5028-4d95-b75c-7c13493a390b
```

In JSON output, the same link appears under:

```json
"result": {
  "id": "ee4c3d6b-5028-4d95-b75c-7c13493a390b",
  "url": "https://www.speedtest.net/result/c/ee4c3d6b-5028-4d95-b75c-7c13493a390b"
}
```

---

## What the installer does

For Debian / Ubuntu:

```bash
apt update -y
apt install -y curl ca-certificates gnupg jq
curl -fsSL https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.deb.sh | bash
apt install -y speedtest
```

For CentOS / AlmaLinux / Rocky / Fedora:

```bash
dnf install -y curl ca-certificates gnupg2 jq
curl -fsSL https://packagecloud.io/install/repositories/ookla/speedtest-cli/script.rpm.sh | bash
dnf install -y speedtest
```

---

## Example Output

```text
Speedtest by Ookla

     Server: Speedtest.net - Jakarta (id = 00000)
        ISP: Example ISP
    Latency:     5.21 ms   (0.43 ms jitter)
   Download:    94.52 Mbps
     Upload:    87.14 Mbps
Packet Loss:     0.0%
 Result URL: https://www.speedtest.net/result/c/ee4c3d6b-5028-4d95-b75c-7c13493a390b
```

---

## Supported Systems

- Debian
- Ubuntu
- CentOS
- AlmaLinux
- Rocky Linux
- Fedora

---

## Official Sources

- Ookla CLI: https://www.speedtest.net/apps/cli
- Ookla Linux Repository: https://packagecloud.io/ookla/speedtest-cli
- GitHub Repository: https://github.com/ziflazz-sketch/Speedtest

---

## License

Use according to Ookla's terms for the official CLI.

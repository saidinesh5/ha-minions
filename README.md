# ha-minions

Personal umbrella repository for lightweight, low-overhead Home Assistant custom integrations.

## Integrations

| Integration | Domain | Description | HACS |
| :--- | :--- | :--- | :--- |
| **[ha-dh-proxy](https://github.com/saidinesh5/ha-dh-proxy)** | `ha_dh_proxy` | Pure-Python async Dahua / CP Plus (InstaOn Cloud) P2P proxy for Home Assistant. Multiplexes NVR channels over one P2P tunnel with zero idle network load, RTSP + snapshot endpoints, fallback RAM cache, heartbeat watchdog, and data-transfer sensors. | [![Open in HACS](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=saidinesh5&repository=ha-dh-proxy&category=integration) |
| **[ha-yolo-lite](https://github.com/saidinesh5/ha-yolo-lite)** | `ha_yolo_lite` | Ultra-lightweight CPU YOLOv8/v11 object detection (<25–50 MB RAM) using LiteRT/TFLite or ONNX Runtime with a persistent pre-allocated worker, configurable polling & class filters, and a built-in **YOLO ROI** sidebar editor to draw detection zones on live camera feeds. | [![Open in HACS](https://my.home-assistant.io/badges/hacs_repository.svg)](https://my.home-assistant.io/redirect/hacs_repository/?owner=saidinesh5&repository=ha-yolo-lite&category=integration) |

## How They Work Together

```mermaid
flowchart LR
    NVR["Dahua / CP Plus NVR\n(P2P / InstaOn Cloud)"] -->|UDP P2P Tunnel| Proxy["ha-dh-proxy\n(RTSP + Snapshot Proxy)"]
    Proxy -->|On-demand Snapshot| Yolo["ha-yolo-lite\n(CPU YOLOv8/v11 + ROI UI)"]
    Proxy -->|Camera & Traffic Entities| HA["Home Assistant"]
    Yolo -->|Person / Vehicle Sensors\n& Annotated Image| HA
```

## Installation

### Option 1: HACS (Recommended)

HACS installs one integration per repository. Click the **Open in HACS** badges above, or add each repository manually in **HACS → Integrations → ⋮ → Custom repositories** (Category: **Integration**):

- `https://github.com/saidinesh5/ha-dh-proxy`
- `https://github.com/saidinesh5/ha-yolo-lite`

Then install each integration and restart Home Assistant.

### Option 2: Install Script (Manual / Local Deploy)

Clone this umbrella repo (with submodules) and run `install.sh` pointing to your Home Assistant config directory:

```bash
git clone --recurse-submodules https://github.com/saidinesh5/ha-minions.git
cd ha-minions
./install.sh /config
```

You can also install a single integration:

```bash
./install.sh /config ha-dh-proxy
./install.sh /config ha-yolo-lite
```

Restart Home Assistant after installing, then add the integrations via **Settings → Devices & Services → Add Integration**.

## Updating Submodules

```bash
git submodule update --init --recursive
git submodule update --remote --merge
```

## License

MIT — see [LICENSE](LICENSE).

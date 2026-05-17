# HoVer-Net Cell Nuclei Segmentation and Classification Template

This template provides a practical starter project for course work based on
[HoVer-Net](https://github.com/vqdang/hover_net). It includes:

- A suggested directory structure
- Windows PowerShell scripts for setup, training, and inference
- Config placeholders you can edit for your machine and dataset

## 1) Project Layout

```text
HoVer-Net细胞核分割与分类/
├─ README.md
├─ .gitignore
├─ configs/
│  ├─ paths.example.psd1
│  └─ type_info_consep.json
├─ data/
│  ├─ raw/
│  ├─ patches/
│  └─ infer_input/
├─ outputs/
│  ├─ checkpoints/
│  ├─ inference/
│  └─ logs/
└─ scripts/
   ├─ bootstrap.ps1
   ├─ train_consep.ps1
   ├─ infer_tile.ps1
   └─ infer_wsi.ps1
```

## 2) Quick Start

1. Edit `configs/paths.example.psd1` and save your own copy, for example:
   `configs/paths.local.psd1`.
2. Run setup script:
   - `powershell -ExecutionPolicy Bypass -File .\scripts\bootstrap.ps1 -ConfigPath .\configs\paths.local.psd1`
3. Train:
   - `powershell -ExecutionPolicy Bypass -File .\scripts\train_consep.ps1 -ConfigPath .\configs\paths.local.psd1 -Gpu 0`
4. Tile inference:
   - `powershell -ExecutionPolicy Bypass -File .\scripts\infer_tile.ps1 -ConfigPath .\configs\paths.local.psd1 -Gpu 0`

## 3) Important Notes

- For CoNSeP/Kumar/CPM17 checkpoints, use `model_mode=original`.
- For PanNuke/MoNuSAC checkpoints, use `model_mode=fast`.
- If model is segmentation-only, set `nr_types=0`.
- This template assumes you already prepared data patches in HoVer-Net format.

## 4) Data Format Reminder

HoVer-Net expects numpy patch files:

- Segmentation + classification: `[RGB, inst, type]` (5 channels)
- Segmentation only: `[RGB, inst]` (4 channels)

You can use the official `extract_patches.py` from HoVer-Net to build patches.

## 5) Deliverables Suggestion for Course Work

- Trained checkpoint and inference outputs
- Overlay visualizations with type colors
- Segmentation metrics: Dice, AJI, PQ
- Classification metrics: per-class instance-level F1


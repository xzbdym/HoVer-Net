@{
    # Root path where official hover_net repository will be cloned
    HoverNetRepoRoot = "F:\HoVer-Net细胞核分割与分类\external\hover_net"

    # Optional: path to an existing hover_net repo; if set, bootstrap skips clone
    ExistingHoverNetRepoRoot = ""

    # Conda env name
    CondaEnvName = "hovernet"

    # Dataset and outputs
    DataRoot = "F:\HoVer-Net细胞核分割与分类\data"
    OutputRoot = "F:\HoVer-Net细胞核分割与分类\outputs"
    WeightRoot = "F:\HoVer-Net细胞核分割与分类\weights"

    # Training
    DatasetName = "consep"
    NrTypes = 4

    # Inference defaults
    ModelMode = "original"  # consep/kumar/cpm17 -> original ; pannuke/monusac -> fast
    TileInputDir = "F:\HoVer-Net细胞核分割与分类\data\infer_input"
    TileOutputDir = "F:\HoVer-Net细胞核分割与分类\outputs\inference\tile"

    WsiInputDir = "F:\HoVer-Net细胞核分割与分类\data\infer_input"
    WsiOutputDir = "F:\HoVer-Net细胞核分割与分类\outputs\inference\wsi"
    WsiCacheDir = "F:\HoVer-Net细胞核分割与分类\outputs\cache"

    # Checkpoint path used by inference scripts
    ModelPath = "F:\HoVer-Net细胞核分割与分类\weights\consep_hovernet.tar"
}


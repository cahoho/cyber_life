# welcome to CyberLife

![Engine](https://img.shields.io/badge/Engine-Unity6-green?logo=unity&logoColor=white) ![Framework](https://img.shields.io/badge/Framework-PyTorch-ee4c2c?logo=pytorch&logoColor=white)

## you need to know:

- inspiration comes from **DETROIT: BECOME HUMAN**
- for study and research purpose only
- developed by me(cahoho) and ai
- using Unity6000.3.28f1

## prepare

- Download [Cartoon Cat](https://assetstore.u3d.cn/packages/p/cartoon-cat-70180)
  and the [URP environment](https://assetstore.u3d.cn/packages/3d/environments/assetstore-package-20001213)
  into `Assets/Addons`.
- Download `yolov8n.pt` into `Tools/perception_service/models`. The project
  already includes `download_model.ps1`.
- VLM configuration is optional. Without an API key, deterministic local
  object/place/navigation questions still work.
- Prepare the Python environment from `Tools/perception_service`:

  ```powershell
  python -m venv venv
  .\venv\Scripts\Activate.ps1
  python -m pip install -r requirements-cuda128.txt
  ```

  `requirements-cuda128.txt` matches the verified CUDA 12.8 environment.
  For CPU-only machines, install a matching CPU PyTorch build first and then
  `requirements.txt`.

## have a try

1. Verify the Python interpreter and CUDA runtime:

   ```powershell
   python -c "import torch; print(torch.__version__, torch.cuda.is_available())"
   ```

2. Start the perception service and keep this terminal open:

   ```powershell
   cd Tools\perception_service
   .\run.ps1 -Backend yolo -Device 0
   ```

   The script uses this directory's `venv\Scripts\python.exe` directly, so it
   cannot silently fall back to a system Python without PyTorch.

3. In another terminal, verify the service:

   ```powershell
   Invoke-RestMethod http://127.0.0.1:8710/health
   ```

   Expect `status=ready`. Start the service before or after Play Mode; the
   current HTTP client uses the next captured frame when the service returns.

4. In Unity, open `Assets/Scenes/SampleScene.unity` and enter Play Mode.
   Frames and metadata are written under `Logs/perception/<session_id>`.

For CPU fallback, use `.\run.ps1 -Backend yolo -Device cpu`. If port `8710`
is refused, Unity is not the source of the failure: the Python service process
has not started or has exited. See `Tools/perception_service/README.md` for
troubleshooting details.


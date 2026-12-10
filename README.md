# Deepfake Detection

This project contains a Flask/PyTorch backend and a React/Vite frontend for image and video deepfake analysis.

## Windows requirements

Install these before starting:

- **Windows 10 or 11 (64-bit)**
- **Python 3.11 (64-bit)** — include the Python Launcher (`py`) during installation.
- **Node.js 22.12 or newer (22 LTS recommended)** — includes npm.
- Internet access for the first-time dependency installation.

The trained model checkpoints are already included in `models/`. You do not need to download them again.

## 1. Set up the backend (first time only)

1. Extract the complete ZIP to a normal folder, for example `C:\Projects\Deepfake-Detection`.
2. Open that folder in File Explorer.
3. Double-click **`setup_backend.bat`** and wait for installation to finish.

The setup script creates a local `.venv` folder and installs the Python packages. PyTorch is installed with its CPU build, so a CUDA/NVIDIA GPU is not required.

If Windows blocks the script, right-click it and choose **Run** or open Command Prompt in the project folder and run:

```bat
setup_backend.bat
```

## 2. Start the backend

Double-click **`start_backend.bat`**.

The first startup loads the EfficientNet-B0 checkpoint and may take a little time. Keep this terminal open. The API runs at:

- `http://127.0.0.1:5000`
- API status: `http://127.0.0.1:5000/`

A successful startup prints `Deepfake detection model loaded successfully!`.

## 3. Start the frontend

Open a **second** Command Prompt in the project folder and run:

```bat
cd frontend
npm install
npm run dev
```

Or double-click **`start_frontend.bat`**, which installs frontend packages if needed and starts Vite.

Open the local URL printed by Vite (normally `http://localhost:5173`).

Keep both the backend and frontend terminals running while using the application.

## 4. Stop the application

Press `Ctrl + C` in each terminal to stop the frontend and backend.

## Project layout

```text
Deepfake-Detection/
├── backend/
│   ├── app.py
│   └── database.py
├── dataset/
│   ├── fake/
│   └── real/
├── frontend/
│   ├── public/
│   ├── src/
│   ├── package.json
│   └── package-lock.json
├── models/
│   ├── efficientnet_b0_finetuned_best.pth
│   └── efficientnet_b0_finetuned_kaggle_best.pth
├── evaluate_model.py
├── requirements.txt
├── setup_backend.bat
├── start_backend.bat
└── start_frontend.bat
```

The existing `provenance.db`, Grad-CAM output files, and model checkpoints are retained. The SQLite database contains the project's previous analysis history; do not delete it if you want to keep those records. If the database is removed, the backend creates a new empty database on the next start.

## Dataset evaluation (optional)

The evaluation script expects test images in these folders:

```text
dataset/
├── fake/
│   ├── image1.jpg
│   └── ...
└── real/
    ├── image1.jpg
    └── ...
```

Then, with the backend virtual environment activated, run:

```bat
.venv\Scripts\activate
python evaluate_model.py
```

The ZIP currently includes the `fake` and `real` dataset folders, but no test images. Add your own evaluation images before running this optional script.

## Troubleshooting

- **`py` is not recognized:** reinstall Python 3.11 and enable the Python Launcher, or create the virtual environment manually with `python -m venv .venv`.
- **`npm` is not recognized:** install Node.js 22 LTS, then close and reopen Command Prompt.
- **Frontend cannot connect to Flask:** make sure `start_backend.bat` is still running and `http://127.0.0.1:5000/` opens in your browser.
- **Port 5000 or 5173 is already in use:** close the other application using that port before starting this project.
- **Dependency installation fails:** check your internet connection, then rerun the relevant setup/install command.

The frontend uses `VITE_API_URL` when set; otherwise it connects to `http://127.0.0.1:5000`.

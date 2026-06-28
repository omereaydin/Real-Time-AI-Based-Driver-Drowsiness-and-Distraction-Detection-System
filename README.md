# Driver Drowsiness and Distraction Detection

A real-time driver-monitoring prototype that uses a camera feed to identify signs of drowsiness and distraction. It combines facial landmarks, eye and mouth measurements, Haar Cascade face detection, and YOLOv8 cell-phone detection to display warnings and play an alarm when configured conditions are met.

## Features

- Detects prolonged eye closure using Eye Aspect Ratio (EAR).
- Detects yawns from facial-landmark mouth distance and counts completed yawns.
- Detects cell phones with a pretrained YOLOv8 model.
- Shows a visual warning when no face is visible.
- Supports webcam indexes, Windows camera backends, and network stream URLs.
- Provides visual overlays and optional audio alerts.
- Includes a Windows launcher and a camera-scanning utility for DroidCam setup.

## Technologies Used

- Python
- OpenCV
- Dlib and the 68-point facial-landmark predictor
- NumPy
- Imutils
- Ultralytics YOLOv8 with PyTorch
- Haar Cascade face detection
- Playsound and Python threading

## Requirements

- Windows 10 or 11 is recommended for the supplied DroidCam launcher.
- Python 3.10, 3.11, or 3.12. The launcher does not support Python 3.14.
- A webcam, DroidCam virtual camera, or readable video-stream URL.
- DroidCam PC Client and the mobile app when using a phone as the camera.
- The external model files listed below.

The Windows launcher creates `.venv-win` and installs the focused runtime dependencies automatically. `requirements.txt` is retained as the original, broader environment dependency list.

## How to Run on Windows with DroidCam

1. Install and open DroidCam on the phone and the DroidCam PC Client on Windows.
2. Connect the phone and confirm that video appears in the PC Client.
3. Install Python 3.10, 3.11, or 3.12.
4. Place `shape_predictor_68_face_landmarks.dat` in the project root.
5. Open Command Prompt in the project directory and run:

```bat
run_windows_droidcam.cmd
```

The launcher creates a local virtual environment, installs runtime packages, downloads `yolov8n.pt` when it is missing, and starts `app3.py`.

If the default camera is not DroidCam, scan the available cameras:

```bat
run_windows_droidcam.cmd scan
```

Then run with the reported camera index and, optionally, backend:

```bat
run_windows_droidcam.cmd 1
run_windows_droidcam.cmd 1 msmf
```

A DroidCam network stream can also be used:

```bat
run_windows_droidcam.cmd http://PHONE_IP:4747/video
```

Press `q` while an application window is focused to stop the program. See [WINDOWS_DROIDCAM.md](WINDOWS_DROIDCAM.md) for the short Windows-specific guide.

## Manual Run

After installing the required Python packages and placing the model files in the project root, run:

```bash
python app3.py --shape-predictor shape_predictor_68_face_landmarks.dat --alarm alarm.wav --webcam 0 --camera-backend auto
```

Use `python scan_cameras.py` on Windows to inspect camera indexes and OpenCV backends.

## Required External Files

The following pretrained model files are intentionally excluded from Git because they are generated/downloaded dependencies or large binary assets:

- `shape_predictor_68_face_landmarks.dat` — required for eye and mouth landmarks. Download the compressed predictor from [Dlib](http://dlib.net/files/shape_predictor_68_face_landmarks.dat.bz2), extract it, and place the `.dat` file in the project root.
- `yolov8n.pt` — required for cell-phone detection. The Windows launcher downloads it automatically when absent; Ultralytics can also obtain the pretrained YOLOv8 nano weights.

These runtime assets are already supplied in the repository folder and must remain beside `app3.py`:

- `haarcascade_frontalface_default.xml`
- `alarm.wav` (optional at runtime, but required for audible alerts)

## Main Project Files

```text
app3.py                              Main detection application
scan_cameras.py                      Camera index/backend scanner
run_windows_droidcam.cmd             Windows setup and launch script
WINDOWS_DROIDCAM.md                  DroidCam instructions
requirements.txt                     Original dependency list
haarcascade_frontalface_default.xml  Face detector configuration
alarm.wav                            Alert sound
```

## Evaluation Status

Quantitative accuracy, precision, recall, latency, and FPS metrics were not formally measured. The project is a functional prototype, so no benchmark or production-performance claim should be inferred from the implementation.

## Screenshots

Screenshots will be added here after authentic application captures are available.

## License

License not specified.

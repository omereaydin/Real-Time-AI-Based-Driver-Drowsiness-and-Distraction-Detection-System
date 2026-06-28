# Windows DroidCam Calistirma

1. DroidCam PC client'i Windows'ta acin ve telefonu baglayin.
2. Windows'ta Python 3.10, 3.11 veya 3.12 kurulu olsun. Python 3.14 bu proje icin uygun degil.
3. Bu proje klasorunu Windows tarafinda bir klasore kopyalayin.
4. CMD acip klasore girin.
5. Tek komut:

```bat
run_windows_droidcam.cmd
```

Farkli kamera indexi gerekirse:

```bat
run_windows_droidcam.cmd 1
run_windows_droidcam.cmd 2
```

Script `.venv-win` olusturur, gerekli Python paketlerini kurar, `yolov8n.pt` eksikse indirir ve `app3.py` dosyasini DirectShow ile baslatir.

Gerekli dosyalar ayni klasorde olmali:

```text
app3.py
shape_predictor_68_face_landmarks.dat
haarcascade_frontalface_default.xml
alarm.wav
run_windows_droidcam.cmd
```

import cv2


BACKENDS = [
    ("dshow", cv2.CAP_DSHOW),
    ("msmf", cv2.CAP_MSMF),
    ("any", cv2.CAP_ANY),
]


def main():
    found = False
    first_found = None
    print("[INFO] OpenCV camera scan started.")
    print("[INFO] DroidCam PC Client acik ve telefona bagli olmali.")

    for backend_name, backend in BACKENDS:
        print(f"\n[INFO] Backend: {backend_name}")
        for index in range(10):
            cap = cv2.VideoCapture(index, backend)
            ok, frame = cap.read()
            if ok and frame is not None:
                found = True
                if first_found is None:
                    first_found = (index, backend_name)
                height, width = frame.shape[:2]
                print(f"  OK index={index} size={width}x{height}")
            else:
                print(f"  -- index={index}")
            cap.release()

    if not found:
        print("\n[ERROR] OpenCV hic kamera okuyamadi.")
        print("[INFO] DroidCam Client icinde video gorunuyor mu kontrol edin.")
        print("[INFO] Windows Camera uygulamasinda DroidCam secilebiliyor mu kontrol edin.")
        print("[INFO] WiFi kullaniyorsaniz IP stream deneyin:")
        print("       run_windows_droidcam.cmd http://TELEFON_IP:4747/video")
        return 1

    print("\n[INFO] Calistirma ornegi:")
    index, backend_name = first_found
    print(f"       run_windows_droidcam.cmd {index} {backend_name}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

# Güvenli Temizlik Planı

Bu plan 28 Haziran 2026 tarihinde klasör silme yapılmadan hazırlanmıştır. Aşağıdaki hiçbir dosya veya klasör kullanıcı onayı alınmadan silinmeyecektir.

## Analiz Özeti

- Kök dizinde 47 dosya ve 8 yardımcı/metadata klasörü bulundu.
- `.venv-win/` altında 28.329 dosya bulunuyor; bu klasör yeniden üretilebilir bir Windows Python sanal ortamıdır.
- `.downloads/` içindeki Python kurucusu yaklaşık 26 MB, `.cache/` yaklaşık 140 KB ve kök `__pycache__/` yaklaşık 60 KB boyutundadır.
- `shape_predictor_68_face_landmarks.dat` 99.693.937 bayt (yaklaşık 99,7 MB), `yolov8n.pt` 6.549.796 bayt (yaklaşık 6,5 MB) boyutundadır.
- `.git/` dizini boş ve mevcut klasör etkin bir Git repository değil. `.agents/` ve `.codex/` dizinleri de boş. Bu üç dizin için silme işlemi planlanmadı.
- Render klasörü (`render*/`, `v*_full_render/`, `rules_render/`, `ghostwriter_images/`) şu anda bulunmuyor.

## Korunacak Proje Dosyaları

Bu dosyalar kaynak kodu, çalışma akışı veya runtime varlığı olduğu için silinmeyecek:

- `app3.py`
- `scan_cameras.py`
- `run_windows_droidcam.cmd`
- `WINDOWS_DROIDCAM.md`
- `README.md`
- `requirements.txt`
- `haarcascade_frontalface_default.xml`
- `alarm.wav`
- `.gitignore`
- `cleanup_plan.md`

`requirements.txt` korunacaktır. Ancak dosya mevcut uygulamanın kullandığından çok daha geniş bir ortam paket listesi içeriyor ve `dlib` paketini doğrudan listelemiyor. Bu, silme konusu değil; ileride ayrı bir bağımlılık sadeleştirmesi olarak ele alınmalıdır.

## Büyük Model Dosyaları — Ayrı Onay Gerektirir

Bu dosyalar uygulama tarafından kullanılıyor ve `.gitignore` ile Git dışında bırakıldı. Standart temizlik grubuna dahil edilmediler ve açık, ayrı onay olmadan silinmeyecekler:

- `shape_predictor_68_face_landmarks.dat` — yaklaşık 99,7 MB; yüz işaret noktaları için zorunlu.
- `yolov8n.pt` — yaklaşık 6,5 MB; telefon tespiti için kullanılıyor ve Windows scripti eksikse tekrar indirebiliyor.

## Onay Sonrası Silinmesi Önerilen Cache ve Environment İçeriği

Tamamı yeniden üretilebilir ve GitHub repository içinde bulunmamalı:

- `.venv-win/` — yerel Windows sanal ortamı, 28.329 dosya.
- `__pycache__/` — derlenmiş Python cache dosyaları.
- `.cache/` — Matplotlib/Ultralytics çalışma cache'i.
- `Ultralytics/` — `settings.json` ve `persistent_cache.json` yerel ayar/cache dosyaları.
- `.downloads/` — `python-3.12.10-amd64.exe` yerel kurulum çıktısı, yaklaşık 26 MB.

## Onay Sonrası Silinmesi Önerilen Tez/Referans/Çıktı Dosyaları

### Word raporları ve referans belgeler

- `thesis_report.docx`
- `thesis_report_v2.docx`
- `thesis_report_v3.docx`
- `thesis_report_v4.docx`
- `thesis_report_v5.docx`
- `thesis_report_v6.docx`
- `thesis_report_v7_style_fixed.docx`
- `thesis_report_final.docx`
- `ReportFormat (2).docx`
- `friend_thesis.docx`

### Tez taslakları

- `thesis_draft.md`
- `thesis_draft_old.md`
- `thesis_draft_v2.md`
- `thesis_draft_v3.md`
- `thesis_draft_v4.md`
- `thesis_draft_v5.md`
- `thesis_draft_v6.md`
- `thesis_draft_audit.md`

### Denetim, kalite ve manuel düzeltme notları

- `manual_fix_list.md`
- `manual_fix_list_old.md`
- `manual_fix_list_v2.md`
- `final_quality_check_v3.md`
- `final_quality_check_v4.md`
- `final_quality_check_v5.md`
- `final_quality_check_v6.md`
- `final_check_final.md`
- `format_audit_v5.md`
- `format_audit_v6.md`
- `font_audit_v3.md`
- `style_audit_v7.md`

### Tez hazırlama bilgileri, kuralları ve araçları

- `project_info.md`
- `project_details_final.md`
- `thesis_rules.md`
- `thesis_rules_review.md`
- `tools_md_to_docx.py`
- `tools_build_thesis_v5.py`

Bu iki Python dosyası uygulama kaynak kodu değil, tez DOCX üretim araçlarıdır. Ana çalışma dosyaları olan `app3.py` ve `scan_cameras.py` ile karıştırılmamalıdır.

## `.gitignore` Kapsamı

Güncellenen `.gitignore`; Python cache'lerini, sanal ortamları, yerel cache/indirme klasörlerini, tez ve render çıktılarını, işletim sistemi artıklarını ve büyük model formatlarını Git dışında tutar. Böylece temizlik onayı verilmeden de bu içerikler yanlışlıkla GitHub'a eklenmez.

## Uygulama Koşulu

Silme işlemi yalnızca kullanıcı hangi grupları onayladığını açıkça belirttikten sonra yapılacaktır. Model dosyaları için genel temizlik onayı yeterli sayılmayacak; dosya adlarıyla ayrı onay istenecektir.

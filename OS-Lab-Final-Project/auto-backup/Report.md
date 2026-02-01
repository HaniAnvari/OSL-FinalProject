#### **1. مقدمه**
> این پروژه یک ابزار خط فرمان (CLI) به نام `auto-backup` برای پشتیبان‌گیری خودکار در سیستم‌های لینوکس است. این ابزار با استفاده از `tar` و `cron` بک‌آپ از مسیرهای مشخص را ایجاد می‌کند و به صورت یک بسته `.deb` قابل نصب است.

---

#### **2. توضیح کد**
- **اسکریپت اصلی (`src/auto-backup`):**  
  ```bash
  # اجرای بک‌آپ با فرمت تاریخ
  TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
  BACKUP_FILE="${DEST_DIR}/backup_${TIMESTAMP}.tar.gz"
  tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .
  ```
  - **توضیح:** از `date` برای ایجاد نام فایل بک‌آپ با تاریخ استفاده می‌شود.

- **تنظیم cron (`auto-backup-lib.sh`):**  
  ```bash
  (crontab -l 2>/dev/null; echo "0 2 * * * /usr/bin/auto-backup") | crontab -
  ```
  - **توضیح:** تنظیم cron برای اجرای هر شب ساعت 2 صبح.

---


#### **3. نصب و استفاده**
```bash
# نصب بسته
sudo dpkg -i auto-backup_1.0.0_all.deb

# اجرای بک‌آپ
auto-backup

# تنظیم cron
auto-backup --setup-cron
```

---

#### **4. اعضا**
- نام تیم: **تیم X**
- اعضا:  
  1. هانی انوری
  2. سعید رزاقی
  3. محمدرضا گنجی
  4. نوید باقریان

---
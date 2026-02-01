#!/bin/bash
# auto-backup-lib.sh - Shared library for auto-backup package
# This file is sourced by other scripts, not executed directly

show_help() {
    echo "auto-backup - ابزار پشتیبان‌گیری خودکار"
    echo "استفاده: auto-backup [--help | --version | --setup-cron]"
    echo ""
    echo "گزینه‌ها:"
    echo "  --help       نمایش راهنما"
    echo "  --version    نمایش نسخه"
    echo "  --setup-cron تنظیم cron برای اجرای خودکار"
}

show_version() {
    VERSION="1.0.0"
    echo "auto-backup $VERSION"
}

# تنظیم cron
setup_cron() {
    echo "تنظیم cron برای اجرای هر شب ساعت 2 صبح..."
    (crontab -l 2>/dev/null; echo "0 2 * * * /usr/bin/auto-backup") | crontab -
    echo "✅ cron با موفقیت تنظیم شد!"
}

# اجرای بک‌آپ
backup_source() {
    # خواندن تنظیمات از فایل پیکربندی
    source "$(dirname "$0")/auto-backup.conf"

    # بررسی وجود مسیر منبع
    if [[ ! -d "$SOURCE_DIR" ]]; then
        log_error "خطا: مسیر منبع '$SOURCE_DIR' وجود ندارد!"
        exit 1
    fi

    # ایجاد نام فایل بک‌آپ با تاریخ
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    BACKUP_FILE="${DEST_DIR}/backup_${TIMESTAMP}.tar.gz"

    # ایجاد بک‌آپ
    tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .
    log_success "بک‌آپ با موفقیت ایجاد شد: $BACKUP_FILE"
}

# لاگ‌گیری
log_success() { echo -e "\033[1;32m[✓] $1\033[0m"; }
log_error() { echo -e "\033[1;31m[!] $1\033[0m"; }
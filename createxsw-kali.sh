
#!/data/data/com.termux/files/usr/bin/bash

# ==========================================
#             CREATEXSW
#        KALI NETHUNTER TOOL
# ==========================================

set -Ee
LOG="$HOME/createxsw.log"
INSTALLER="$HOME/nethunter-installer"

trap 'echo; echo "[ERROR] Hata oluştu! Satır: $LINENO"; echo "Log: $LOG"; exit 1' ERR

clear

cat <<'EOF'
################################################
##                                            ##
##             CREATEXSW                     ##
##          KALI NETHUNTER TOOL              ##
##                                            ##
##             YOUTUBE KANALI                ##
##                CREATEXSW                  ##
##                                            ##
################################################
EOF

echo
read -r -p "Kurulumu başlatmak istiyor musunuz? (Y/N): " ANSWER

case "$ANSWER" in
    Y|y|YES|yes) ;;
    *)
        echo "Kurulum iptal edildi."
        exit 0
        ;;
esac

exec > >(tee -a "$LOG") 2>&1

echo
echo "[1/5] Termux kontrol ediliyor..."

command -v pkg >/dev/null 2>&1 || {
    echo "[ERROR] Termux bulunamadı."
    exit 1
}

echo "[2/5] Paket listeleri güncelleniyor..."
pkg update -y

echo
echo "[3/5] Gerekli paketler kuruluyor..."

pkg install -y wget curl proot tar xz-utils \
    git openssl ca-certificates

echo
echo "[4/5] Kali NetHunter kontrol ediliyor..."

if command -v nethunter >/dev/null 2>&1; then
    ALREADY_INSTALLED=1
    echo "[INFO] Kali NetHunter zaten yüklü!"
else
    ALREADY_INSTALLED=0
    echo "[INFO] Kali NetHunter bulunamadı."
    echo "[INFO] Resmi kurulum başlatılıyor..."

    wget -O "$INSTALLER" https://offs.ec/2MceZWr

    test -s "$INSTALLER"

    bash "$INSTALLER"
fi

echo
echo "[5/5] NetHunter doğrulanıyor..."

if ! command -v nethunter >/dev/null 2>&1; then
    echo "[ERROR] NetHunter komutu bulunamadı."
    exit 1
fi

if nethunter -r whoami 2>/dev/null | grep -qx "root"; then
    ROOT_OK=1
    echo "[SUCCESS] Root oturumu doğrulandı."
else
    ROOT_OK=0
    echo "[WARNING] Root oturumu doğrulanamadı."
fi

echo
echo "################################################"
echo "##                                            ##"
echo "##              CREATEXSW                    ##"
echo "##                                            ##"
echo "################################################"
echo

if [[ "$ALREADY_INSTALLED" -eq 1 ]]; then
    echo "[INFO] KALI NETHUNTER ZATEN YÜKLÜ!"
else
    echo "[SUCCESS] KALI NETHUNTER KURULUMU TAMAMLANDI!"
fi

if [[ "$ROOT_OK" -eq 1 ]]; then
    echo "[SUCCESS] PRoot root oturumu çalışıyor."
else
    echo "[WARNING] Root oturumunu ayrıca kontrol edin."
fi

echo
echo "Başlatma:       nethunter"
echo "Root oturumu:   nethunter -r"
echo "KeX parola:     nethunter kex passwd"
echo "KeX başlatma:   nethunter kex start"
echo
echo "YouTube: CREATEXSW"
echo "Log: $LOG"
echo
echo "CREATEXSW - Kurulum kontrolü tamamlandı."

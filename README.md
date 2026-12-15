
# CREATEXSW
### Kali NetHunter Rootless Installer

**YouTube:** CREATEXSW

---

## 📌 CREATEXSW Nedir?

CREATEXSW, Android cihazlarda Termux aracılığıyla Kali NetHunter Rootless kurulumunu kolaylaştırmak için hazırlanmış bir kurulum aracıdır.

Araç:
- Termux paketlerini kontrol eder.
- Gerekli bağımlılıkları kurar.
- Kali NetHunter kurulumunu kontrol eder.
- Kali zaten yüklüyse yeniden indirme yapmaz.
- Kurulum sonrasında temel kontrolleri gerçekleştirir.
- İşlem kayıtlarını log dosyasına kaydeder.

## 📱 Gereksinimler

- Android cihaz
- Termux
- İnternet bağlantısı
- Yeterli boş depolama alanı
- Kurulum sırasında internet bağlantısının kesilmemesi

## 🚀 Kurulum

1. Termux uygulamasını açın.
2. CREATEXSW aracını çalıştırın.
3. `Y` yazarak kurulumu onaylayın.
4. Resmi Kali NetHunter yükleyicisinin yönergelerini takip edin.
5. Kurulum tamamlandığında NetHunter'ı başlatın.

## 💻 Kali NetHunter Komutları

| Komut | Açıklama |
|---|---|
| `nethunter` | Kali terminalini açar |
| `nethunter -r` | PRoot root oturumunu açar |
| `nethunter kex passwd` | KeX parolası belirler |
| `nethunter kex start` | KeX masaüstünü başlatır |
| `nethunter kex stop` | KeX masaüstünü durdurur |

Kali'den çıkmak için:

```bash
exit
```

## 🔐 Rootless Nedir?

Kali NetHunter Rootless, Kali Linux'un Android üzerinde PRoot aracılığıyla çalıştırılmasıdır.

**Önemli:** PRoot içindeki `root` kullanıcısı, Android cihazın gerçek root yetkisine sahip olduğu anlamına gelmez.

Rootless sürüm, gerçek Android root erişimi gerektirmez.

## 🖥️ KeX Masaüstü

Grafik arayüzü kullanmak için:

**1. Parola belirleyin:**

```bash
nethunter kex passwd
```

**2. Masaüstünü başlatın:**

```bash
nethunter kex start
```

**3. Masaüstünü kapatın:**

```bash
nethunter kex stop
```

## 🔧 Sık Karşılaşılan Sorunlar

### 1. DNS Hatası

Hata:

```text
Temporary failure resolving
```

İnternet bağlantısını ve Kali DNS yapılandırmasını kontrol edin.

### 2. Termux 404 Hatası

Depo aynası güncel olmayabilir.

```bash
termux-change-repo
```

Farklı ve güncel bir ayna seçtikten sonra:

```bash
pkg update
```

### 3. Kali Zaten Yüklü

CREATEXSW, `nethunter` komutunu algılarsa yeniden kurulum başlatmaz.

### 4. Paket Güncelleme

Kali içerisinde:

```bash
apt update
```

Paketleri yükseltmek için:

```bash
apt upgrade
```

### 5. Root Oturumu Açılmıyor

Şunu deneyin:

```bash
nethunter -r
```

Ardından:

```bash
whoami
```

PRoot root oturumunda `root` çıktısı beklenir.

## ❓ Sık Sorulan Sorular

**Telefonun rootlu olması gerekiyor mu?**

Hayır. Rootless sürüm Android root erişimi gerektirmez.

**Kali her açılışta yeniden mi kuruluyor?**

Hayır. Kurulum tamamlandıktan sonra `nethunter` komutuyla açılır.

**Root yazması telefonun rootlu olduğunu mu gösterir?**

Hayır. Bu, Kali içindeki PRoot kullanıcı oturumudur.

**İnternet olmadan kurulabilir mi?**

Hayır. İlk kurulum ve paket indirmeleri için internet gerekir.

**Kurulum ne kadar sürer?**

İnternet hızına, cihaz performansına ve depolama hızına göre değişir.

## 📚 Resmi Kaynaklar

- [Kali NetHunter Resmi Belgeleri](https://www.kali.org/docs/nethunter/)
- [Kali NetHunter Rootless](https://www.kali.org/docs/nethunter/nethunter-rootless/)

---

## 👑 CREATEXSW

**YouTube:** CREATEXSW

*Technology • Linux • Termux • Kali NetHunter*

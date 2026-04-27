# mkarchiso-said (üretilen profil)

Bu dizin **profil-releng-birlestir.sh** ile oluşturulmuştur: resmi Arch `releng` + Said OS `profiledef` ve ek paketler.

Yeniden üretmek için depo kökünde:

```bash
./scripts/profil-releng-birlestir.sh
```

ISO:

```bash
sudo mkarchiso -v -w /tmp/archiso-said-work -o ../out .
```

"""semayi-listele.sql çıktısını (CSV) rehberle karşılaştırır.

Kullanım: python dogrulama/karsilastir.py sema.csv
"""
import csv
import io
import json
import re
import sys
from pathlib import Path

KOK = Path(__file__).resolve().parent.parent


def csv_oku(yol):
    ham = Path(yol).read_bytes()
    if ham[:2] in (b"\xff\xfe", b"\xfe\xff"):
        metin = ham.decode("utf-16")
    else:
        try:
            metin = ham.decode("utf-8-sig")
        except UnicodeDecodeError:
            metin = ham.decode("cp1254")
    ilk = metin.split("\n", 1)[0]
    satirlar = list(csv.DictReader(io.StringIO(metin), delimiter=max(",;\t", key=ilk.count)))
    if not satirlar or not {"TABLO", "ALAN", "TIP"} <= set(satirlar[0]):
        sys.exit("CSV'de TABLO, ALAN ve TIP başlıkları bulunamadı. Başlıklarla birlikte kaydedin.")
    return satirlar


def genel_ad(tablo):
    """LG_001_01_INVOICE -> LG_XXX_XX_INVOICE, LV_001_01_GNTOTST -> LV_XXX_XX_GNTOTST"""
    tablo = re.sub(r"^(L[GV])_\d{3}_\d{2}_", r"\1_XXX_XX_", tablo.strip().upper())
    return re.sub(r"^(L[GV])_\d{3}_", r"\1_XXX_", tablo)


def rehber_oku():
    veri = json.loads((KOK / "docs" / "veri.json").read_text(encoding="utf-8"))
    rehber, isaretli = {}, set()
    for ad, _, tablo_aciklama, alanlar, _, _, sistem in veri["t"]:
        r = rehber[ad] = {}
        if tablo_aciklama.endswith(("*", "‡")):
            isaretli.add(ad)
        for alan, tip, uzunluk, aciklama in alanlar:
            seri = re.fullmatch(r"(\w*?)(\d+) … (\w*?)(\d+)", alan)
            adlar = ([f"{seri[1]}{i}" for i in range(int(seri[2]), int(seri[4]) + 1)]
                     if seri else [alan])
            for a in adlar:
                r[a.upper()] = ("" if tip == "-" else tip, uzunluk)
        for a in filter(None, (x.strip() for x in sistem.split(","))):
            r[a] = ("", "")
    return rehber, isaretli


def liste(adlar):
    return ", ".join(f"`{a}`" for a in adlar)


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    gercek = {}
    for s in csv_oku(sys.argv[1]):
        gercek.setdefault(genel_ad(s["TABLO"]), {})[s["ALAN"].strip().upper()] = (
            s["TIP"].strip().lower(), (s.get("UZUNLUK") or "").strip())
    rehber, isaretli = rehber_oku()
    ortak = sorted(set(gercek) & set(rehber))
    yeni, yok = sorted(set(gercek) - set(rehber)), sorted(set(rehber) - set(gercek))
    tamam, detay = 0, []
    for t in ortak:
        g, r = gercek[t], rehber[t]
        fazla = [a for a in g if a not in r]
        eksik = [a for a in r if a not in g]
        fark = [f"`{a}` (rehber {r[a][0]}, sizde {g[a][0]})" for a in g
                if a in r and r[a][0] and r[a][0] != g[a][0].replace("nvarchar", "varchar")]
        uzun = [f"`{a}` (rehber {r[a][1]}, sizde {g[a][1]})" for a in g
                if a in r and r[a][1] and g[a][0] == "varchar" and g[a][1] and r[a][1] != g[a][1]]
        if not (fazla or eksik or fark or uzun):
            tamam += 1
            continue
        detay += [f"## {t}", ""]
        for baslik, icerik in (("Rehberde olmayan alanlar", liste(fazla)),
                               ("Sizde olmayan alanlar", liste(eksik)),
                               ("Tipi farklı alanlar", ", ".join(fark)),
                               ("Uzunluğu farklı alanlar", ", ".join(uzun))):
            if icerik:
                detay += [f"{baslik}: {icerik}", ""]
    ozet = [f"- Karşılaştırılan tablo: {len(ortak)}", f"- Tamamen uyuşan: {tamam}",
            f"- Rehberde olmayan tablo: {len(yeni)}", f"- Sizde olmayan tablo: {len(yok)}"]
    dogrulanan = [t for t in ortak if t in isaretli]
    ozet.append(f"- Rehberde * veya ‡ işaretli olup sizde bulunan tablo: {len(dogrulanan)}")
    o = ["# Fark Raporu", ""] + ozet + [""]
    if dogrulanan:
        o += ["## Rehberde * veya ‡ işaretli, sizde bulunan tablolar", "", liste(dogrulanan), ""]
    if yeni:
        o += ["## Rehberde olmayan tablolar", "", liste(yeni), ""]
    if yok:
        o += ["## Sizde olmayan tablolar", "", liste(yok), ""]
    Path("fark-raporu.md").write_text("\n".join(o + detay), encoding="utf-8")
    print("\n".join(ozet) + "\nAyrıntı: fark-raporu.md")


if __name__ == "__main__":
    main()

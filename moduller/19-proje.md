# Proje Modülü

[← Ana sayfa](../README.md) · 1 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`LG_XXX_PROJECT`](#lg_xxx_project) | Proje kartları * | 29 |

## LG_XXX_PROJECT

Proje kartları *

**Birincil anahtar:** `LOGICALREF`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama |
|---|---|---|---|
| `LOGICALREF` | int |  | Kayıt numarası * |
| `CODE` | varchar | 17 | Proje kodu * |
| `NAME` | varchar | 51 | Proje açıklaması * |
| `SPECODE` | varchar | 11 | Proje özel kodu * |
| `CYPHCODE` | varchar | 11 | Proje yetki kodu * |
| `ACTIVE` | smallint |  | Kullanım durumu (kullanımda / kullanım dışı) * |
| `WFSTATUS` | int |  | Kullanımda Değil * |
| `BEGDATE` | datetime |  | Başlangıç tarihi * |
| `ENDDATE` | datetime |  | Bitiş Tarihi * |
| `PRJRESPON` | varchar | 51 | Proje yüklenicisi * |
| `GUID` | varchar |  | Benzersiz kayıt kimliği (GUID) * |
| `IOCTRL` | smallint |  | Giriş / Çıkış Kontrolü * |
| `SPECODE2` | varchar |  | Özel kod 2 * |
| `SPECODE3` | varchar |  | Özel kod 3 * |
| `SPECODE4` | varchar |  | Özel kod 4 * |
| `SPECODE5` | varchar |  | Özel kod 5 * |

Sistem alanları: `CAPIBLOCK_CREATEDBY`, `CAPIBLOCK_CREADEDDATE`, `CAPIBLOCK_CREATEDHOUR`, `CAPIBLOCK_CREATEDMIN`, `CAPIBLOCK_CREATEDSEC`, `CAPIBLOCK_MODIFIEDBY`, `CAPIBLOCK_MODIFIEDDATE`, `CAPIBLOCK_MODIFIEDHOUR`, `CAPIBLOCK_MODIFIEDMIN`, `CAPIBLOCK_MODIFIEDSEC`, `SITEID`, `RECSTATUS`, `ORGLOGICREF`

**İndeksler:** `CODE`; `NAME`; `ACTIVE` + `CODE`; `ACTIVE` + `NAME`

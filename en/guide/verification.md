# Checking Against Your Own Database

[← Home](../README.md) · [Türkçe](../../dogrulama/README.md)

You can compare the table and field names in this guide with your own GO version. The query and the tool are shared with the Turkish guide, and the tool writes its report in Turkish.

1. Change the company and period numbers in [semayi-listele.sql](../../dogrulama/semayi-listele.sql) and run it on the GO database in SQL Server Management Studio.
2. Save the result as CSV (right-click the *Results* area → *Save Results As*). The headers must be included: *Tools → Options → Query Results → SQL Server → Results to Grid → Include column headers*.
3. If Python is installed, run the comparison:

```
python dogrulama/karsilastir.py sema.csv
```

The tool writes missing and extra fields, different types and lengths, and the tables marked `*` or `‡` that exist in your database to `fark-raporu.md`. Views whose names start with `LV_` are read and compared too. It does not show whether the descriptions are correct.

> The query does not read record contents, but table or field names specific to your company will appear in the output. Review the CSV before you share it publicly.

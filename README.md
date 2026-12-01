# data-engineering-labs

Labs for *Data Engineering & Data Management for Engineering* (UNSTPB FILS AIE, Year I Sem I). The labs cover SQL Server and Azure data pipelines (data flows, Databricks notebooks from Azure Data Factory, incremental copy with change tracking) and Power BI reporting (web and sales data, measures, key influencers).

Each `lab-N/` folder holds the lab write-up as a Word document (screenshots and answers) and the data the lab uses: a CSV, an Excel workbook, or the Kaggle house-prices dataset as a zip. PDF exports are not kept in the repo.

## Power BI reports

The `.pbix` reports are stored zipped, one archive per lab (`lab-N-power-bi-reports.zip`). To use them, unzip the archive and open the `.pbix` files with [Power BI Desktop](https://powerbi.microsoft.com/desktop/).

Lab 7's reports are larger than GitHub's 100 MB file limit, so that archive is split into `lab-7-power-bi-reports.zip.001` and `.002`. Open `.001` with 7-Zip, or join the parts first:

```
cat lab-7-power-bi-reports.zip.0* > lab-7-power-bi-reports.zip     # Git Bash / Linux / macOS
copy /b lab-7-power-bi-reports.zip.001+lab-7-power-bi-reports.zip.002 lab-7-power-bi-reports.zip     # Windows cmd
```

## Reusing the files

Clone the repo (`git clone https://github.com/mariosakka/data-engineering-labs`) and take the datasets from the lab folders: `moviesDB.csv` and `Products.xlsx` load directly into Azure, Excel or Power BI, and the house-prices zip is the original Kaggle download.

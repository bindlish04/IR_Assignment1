# Dataset: 20 Newsgroups (subset)

## Source

- **Corpus:** [The 20 Newsgroups Data Set](https://scikit-learn.org/stable/datasets/real_world.html#the-20-newsgroups-dataset)
- **Loader:** `sklearn.datasets.fetch_20newsgroups`
- **Original collection:** Ken Lang; widely used in text classification and IR coursework

## Bundled file

| File | Description |
|------|-------------|
| `20newsgroups_subset.csv` | 60 documents (20 per category) |

### Categories in this subset

| Category | Theme |
|----------|--------|
| `rec.sport.baseball` | Sports / baseball discussion |
| `sci.med` | Science / medicine |
| `talk.politics.misc` | Politics |

### CSV columns

| Column | Description |
|--------|-------------|
| `doc_id` | Unique id, e.g. `rec_sport_baseball_001` |
| `category` | Newsgroup name |
| `text` | Document body (headers/footers/quotes removed by sklearn) |

## Regenerate

```bash
pip install scikit-learn
python scripts/build_dataset.py
```

Requires internet on first run (sklearn caches the full corpus locally).

## Citation (for report)

> The 20 Newsgroups dataset is a collection of approximately 20,000 newsgroup documents,
> partitioned across 20 different newsgroups. This assignment uses a reproducible subset
> of three categories obtained via scikit-learn (`random_state=42`, 20 documents per category).

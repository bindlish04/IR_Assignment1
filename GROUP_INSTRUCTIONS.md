# IR Assignment — Group Instructions

**Project:** Information Retrieval Streamlit Application  
**Course:** AIMLCZG537 / DSECLZG537 (S2-25)  
**Purpose:** This document helps every group member install, run, and verify the application on their own machine before submission.

---

## 1. What you need before starting

| Requirement | Notes |
|-------------|--------|
| **Python 3.10+** | Check with `python3 --version` |
| **Internet (first time only)** | To install packages; the dataset is already bundled |
| **Browser** | Chrome, Firefox, or Edge |
| **Project folder** | Full `IR_Assignment` folder (including `data/20newsgroups_subset.csv`) |

Everyone should use the **same project folder** from your group repository or shared zip. Do not delete the `data/` folder.

---

## 2. Get the project

1. Clone or download the group repository / shared zip.
2. Open a terminal and go to the project folder:

```bash
cd path/to/IR_Assignment
```

3. Confirm these files exist:

```bash
ls app.py requirements.txt data/20newsgroups_subset.csv
```

If `20newsgroups_subset.csv` is missing, ask the team lead to share the full project again.

---

## 3. Install (first time on your machine)

### Step 3.1 — Create a virtual environment

**macOS / Linux:**

```bash
python3 -m venv venv
source venv/bin/activate
```

**Windows (Command Prompt):**

```cmd
python -m venv venv
venv\Scripts\activate
```

**Windows (PowerShell):**

```powershell
python -m venv venv
venv\Scripts\Activate.ps1
```

You should see `(venv)` at the start of your terminal prompt.

### Step 3.2 — Install dependencies

```bash
pip install -r requirements.txt
```

Wait until installation finishes without errors.

### Step 3.3 — Optional: NLTK data

The app works without this step (built-in fallbacks exist). For full stemming/lemmatization:

```bash
python -c "import nltk; nltk.download('punkt'); nltk.download('punkt_tab'); nltk.download('stopwords'); nltk.download('wordnet'); nltk.download('omw-1.4')"
```

If download fails due to SSL on macOS, skip this step—the app will still run.

---

## 4. Run the application

With the virtual environment activated:

```bash
streamlit run app.py
```

**Expected output (similar to):**

```
You can now view your Streamlit app in your browser.
Local URL: http://localhost:8501
```

Open that URL in your browser. To stop the app, press **Ctrl+C** in the terminal.

**If port 8501 is busy:**

```bash
streamlit run app.py --server.port 8502
```

Then open `http://localhost:8502`.

---

## 5. Quick verification (2 minutes)

Before testing every tab, confirm the app loaded correctly:

| Check | Where | Expected |
|-------|--------|----------|
| Page title | Browser tab | “IR Assignment System” or similar |
| Sidebar dataset | Left sidebar | **20 Newsgroups (subset)** |
| Document count | Sidebar | 60 documents total |
| Categories | Sidebar table | 20 each: baseball, sci.med, politics |

Click **Reload 20 Newsgroups subset** in the sidebar. You should see a green success message with **60 documents**.

---

## 6. Full test procedure (by tab)

Record **Pass / Fail** for each step. If something fails, note the error message and tell your group.

### Sidebar (all tabs)

1. Confirm preprocessing checkboxes are visible (Lowercasing, Stop words, etc.).
2. Click **Apply preprocessing to collection** → green success message.
3. Optional: upload a small `.csv` with columns `doc_id`, `category`, `text` and confirm document count updates.

---

### Tab A — Documents & Query

| Step | Action | Pass if… |
|------|--------|----------|
| A1 | Open tab **A. Documents & Query** | Document list appears |
| A2 | Set filter to `rec.sport.baseball` | Only baseball-related docs shown |
| A3 | Enter query: `baseball season` | Query accepted |
| A4 | Select **TF-based ranked retrieval** → **Run retrieval** | Table with Document + Score |
| A5 | Select **Phrase query (positional)** → **Run retrieval** | List of matching document IDs (may be empty for some phrases) |

---

### Tab B — Preprocessing

| Step | Action | Pass if… |
|------|--------|----------|
| B1 | Open tab **B. Preprocessing** | Sample document text shown |
| B2 | Review pipeline steps | Raw tokens → … → Final processed tokens |
| B3 | Check **Inverted index (sample terms)** | JSON with terms and document IDs |
| B4 | Check **Effect of preprocessing** table | Multiple rows with cosine similarity values |
| B5 | Note **Total vocabulary size** | Number shown (typically 2000+) |

---

### Tab C — Stem vs Lemma

| Step | Action | Pass if… |
|------|--------|----------|
| C1 | Open tab **C. Stem vs Lemma** | Comparison table with 3 methods |
| C2 | Check **Example transformations** table | Stemmed and lemmatized columns differ for some words |
| C3 | Read **Conclusion** box | States which method scored higher |

---

### Tab D — Phrase Query

| Step | Action | Pass if… |
|------|--------|----------|
| D1 | Open tab **D. Phrase Query** | Default phrase `new york` (or your team’s default) |
| D2 | View biword and positional index samples | JSON displayed |
| D3 | Check **Query results** table | Rows for Biword and Positional |
| D4 | Compare results | Both columns show document IDs or “None”; note any mismatch warning |

**Suggested test phrase:** `new york` (should match several documents).

---

### Tab E — BST vs B-Tree

| Step | Action | Pass if… |
|------|--------|----------|
| E1 | Open tab **E. BST vs B-Tree** | Dictionary size shown (thousands of terms) |
| E2 | Click **Run BST vs B-Tree benchmark** | Table with BST and B-Tree times |
| E3 | Single-term lookup: `baseball` | BST and B-Tree return document lists and timings |

**Important for report:** Copy the benchmark table into `REPORT.md` (section 6).

---

### Tab F — Tolerant Retrieval

Test each technique from the dropdown:

| Technique | Input to try | Pass if… |
|-----------|--------------|----------|
| **Wildcard query** | Pattern `med*` | List of matching terms (e.g. medical, medicine) |
| **Edit distance** | `basebal` | Suggestions include `baseball` with distance 1 |
| **K-gram index** | `goverment` | Suggestions include `government` |
| **Phonetic correction** | `medicine` | List of phonetically similar terms |

---

### Tab G — Inference

| Step | Action | Pass if… |
|------|--------|----------|
| G1 | Open tab **G. Inference** | Summary sections visible |
| G2 | Click **Download REPORT.md** (if shown) | File downloads |

---

## 7. Terminal smoke test (optional)

For members comfortable with the command line:

```bash
source venv/bin/activate    # Windows: venv\Scripts\activate
python -c "
from pathlib import Path
from src.datasets import load_default_documents
docs, meta = load_default_documents(Path('.'))
assert len(docs) == 60
assert len(meta) == 60
print('OK:', len(docs), 'documents, categories:', meta['category'].value_counts().to_dict())
"
```

**Expected:** `OK: 60 documents` and three categories with 20 documents each.

---

## 8. Group verification checklist

Each member should sign off when done (add names in your group doc):

| # | Item | Member initial / date |
|---|------|------------------------|
| 1 | Installed dependencies without errors | |
| 2 | `streamlit run app.py` opens in browser | |
| 3 | 60 documents load from bundled dataset | |
| 4 | Tab A retrieval returns results | |
| 5 | Tab B preprocessing + inverted index works | |
| 6 | Tab C stem vs lemma table shown | |
| 7 | Tab D phrase query results shown | |
| 8 | Tab E BST/B-Tree benchmark runs | |
| 9 | Tab F all four tolerant techniques tested | |
| 10 | Tab G inference text visible | |
| 11 | Screenshots captured for submission | |

---

## 9. Screenshots for submission

Each member should capture at least one screenshot per tab (same app state is fine). Suggested filenames:

- `01_sidebar_dataset.png`
- `02_tab_a_query.png`
- `03_tab_b_preprocessing.png`
- `04_tab_c_stem_lemma.png`
- `05_tab_d_phrase.png`
- `06_tab_e_trees.png`
- `07_tab_f_tolerant.png`
- `08_tab_g_inference.png`

Store screenshots in a folder agreed by your group (e.g. `screenshots/`).

---

## 10. Troubleshooting

### `ModuleNotFoundError: No module named 'src.indexing'` (or `src.preprocessing`, etc.)

This almost always means **the `src` folder is incomplete or missing files**, not that Python is broken.

**Step 1 — Check required files exist**

From the project root (folder that contains `app.py`):

```bash
ls src/
```

You **must** see at least:

- `indexing.py`
- `preprocessing.py`
- `datasets.py`
- `trees.py`
- `tolerant_retrieval.py`
- `__init__.py`

**Step 2 — Verify the project**

```bash
python scripts/verify_project.py
```

If it prints `MISSING FILES`, re-clone the full repository (do not copy only `app.py`):

```bash
git clone https://github.com/bindlish04/IR_Assignment1.git
cd IR_Assignment1
```

**Step 3 — Run from the correct folder**

The terminal must be in the directory that contains **`app.py`** and the **`src/`** folder:

```bash
cd path/to/IR_Assignment1    # or IR_Assignment
streamlit run app.py
```

Or use the helper script (macOS/Linux):

```bash
chmod +x run.sh
./run.sh
```

Windows:

```cmd
run.bat
```

**Do not** run `streamlit run app.py` from inside the `src/` subfolder.

---

| Problem | Solution |
|---------|----------|
| `python3: command not found` | Install Python 3.10+ or use `python` instead of `python3` |
| `streamlit: command not found` | Activate `venv`, then `pip install -r requirements.txt` |
| `No module named 'src'` | Run from project root; ensure full repo clone (see above) |
| `No module named 'src.indexing'` | Missing `src/indexing.py` — re-clone repo; run `python scripts/verify_project.py` |
| App shows 0 documents | Ensure `data/20newsgroups_subset.csv` exists; click **Reload 20 Newsgroups subset** |
| NLTK download SSL error | Ignore; app uses fallbacks (see Step 3.3) |
| Port already in use | Use `--server.port 8502` |
| Blank page in browser | Try another browser; check terminal for errors |

---

## 11. BITS Virtual Lab (when submitting)

1. Copy the **entire** `IR_Assignment` folder to the lab machine.
2. Open terminal in that folder.
3. Repeat Section 3 (install) and Section 4 (run) on the lab system.
4. Take screenshots from the lab Streamlit session as required by the assignment.

The bundled CSV means you do **not** need internet on the lab machine for the dataset (only for `pip install` if packages are not pre-installed).

---

## 12. Who to contact

| Issue | Contact |
|-------|---------|
| Missing files / broken repo | Team lead |
| Assignment rubric / deadlines | Course forum (Taxila) |
| App bug after following this guide | Developer who set up the project + share terminal error screenshot |

---

## 13. Reference commands (copy-paste)

```bash
cd path/to/IR_Assignment
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
streamlit run app.py
```

**Dataset:** 20 Newsgroups subset — see `data/DATASET.md`  
**Report template:** `REPORT.md`  
**Technical README:** `README.md`

---

*Last updated for IR Assignment S2-25 — Streamlit + 20 Newsgroups subset.*

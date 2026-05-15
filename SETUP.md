# Setup guide (Windows + VS Code / Cursor)

Follow these steps **once**. After that, you only run notebook cells.

## What was prepared for you

| Item | Purpose |
|------|---------|
| `.venv/` | Project Python environment (all packages live here) |
| `requirements.txt` | Package list |
| `setup.ps1` | Creates venv + installs packages + registers Jupyter kernel |
| `.vscode/settings.json` | Points VS Code to `.venv` automatically |
| `data/` | Your CSV dataset |
| `outputs/` | Folder for exports later |
| `analysis.ipynb` | Beginner exploration notebook |

## One-time setup (automatic)

### Option A — Run the setup script (recommended)

1. **File → Open Folder** → select the **`Data cleaning`** folder.
2. **Terminal → New Terminal** (menu at top).
3. Paste and press Enter:

```powershell
cd "C:\Users\bvsha\OneDrive\Desktop\Data cleaning"
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\setup.ps1
```

Wait until you see **`=== Setup complete ===`**.

### Option B — Manual commands (same result)

```powershell
cd "C:\Users\bvsha\OneDrive\Desktop\Data cleaning"
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install --upgrade pip
.\.venv\Scripts\pip.exe install -r requirements.txt
.\.venv\Scripts\python.exe -m ipykernel install --user --name data-cleaning --display-name "Data Cleaning (.venv)"
```

## Select the correct kernel (fixes `No module named 'numpy'`)

1. Open **`analysis.ipynb`**.
2. Top-right of the notebook: click the **kernel** name (may say "Python 3" or similar).
3. Choose **`Data Cleaning (.venv)`**.
   - If missing: **Select Another Kernel → Python Environments → `.venv (Python 3.x)`**  
     Path should end with: `Data cleaning\.venv\Scripts\python.exe`
4. **Kernel → Restart Kernel** (or restart icon).
5. **Run → Run All** (or run cells from top).

## Select the Python interpreter (for terminals & IntelliSense)

1. `Ctrl+Shift+P` → type **`Python: Select Interpreter`**
2. Pick **`.venv (Python 3.x)`** under your **Data cleaning** folder.

You should see in the status bar: something like **Python 3.x ('.venv': venv)**.

## Daily use (after setup)

1. Open folder **Data cleaning**
2. Open **analysis.ipynb**
3. Kernel = **Data Cleaning (.venv)**
4. Run cells — no extra install steps

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `No module named 'numpy'` | Wrong kernel. Pick **Data Cleaning (.venv)** and restart kernel. |
| `FileNotFoundError` for CSV | **File → Open Folder** on **Data cleaning** (not a parent folder). |
| `setup.ps1` blocked | Run: `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass` then `.\setup.ps1` again. |
| No Python | Install from [python.org](https://www.python.org/downloads/) — check **Add python.exe to PATH**. |

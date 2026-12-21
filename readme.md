
# Style Image Matcher & Excel Populator

A simple desktop web tool that takes an Excel sheet with **style numbers**, finds the matching product images from your network folders, crops out extra white space, and puts the images right into the Excel file for you.

---

## Overall Purpose

Instead of manually searching for product photos and pasting them into Excel one by one, this tool automates the entire job. It reads your style numbers, searches your image folders, resizes and centers each photo neatly inside its cell, and gives you a finished Excel file (`styled_output.xlsx`) to download along with a report of what was found or missing.

---

## How the Information Flows

1. **Upload Excel:** You upload an `.xlsx` file containing a list of style numbers.
2. **Choose Settings:** You tell the app which column has the style numbers, which column should receive the images, and which row to start from.
3. **Scan Folders (Indexed & Cached):**
   - **Primary Folder:** Scans only the main (root) folder for fast lookups.
   - **Fallback Folder (Optional):** Scans inside all subfolders if enabled.
   - Supported image types: `.jpg`, `.jpeg`, `.png`, `.bmp`, `.webp`.
4. **Match Style Numbers:** For each style number in your sheet, the app looks for matching image filenames (not case-sensitive):
   - **Primary Exact:** Filename matches the style number exactly inside the Primary folder.
   - **Secondary Contains:** Filename ends with the style number inside the Fallback folder.
   - **Variations:** Any other image filenames that contain the style number.
5. **Process & Insert Images:**
   - Extra white background around each image is automatically cropped off.
   - Images are resized to fit neatly inside the cell while keeping their original shape (aspect ratio locked).
   - Images are centered inside each cell (row height `80`, column width `22`).
6. **Download & Review:** You download the updated `styled_output.xlsx` file and check the summary tables for **All Records**, **Found Styles**, and **Missing Styles**.

---

## Folder Contents

| File / Folder | Purpose |
| :--- | :--- |
| `app_combined.py` | The main application code (UI, folder scanning, matching, cropping, and Excel export). |
| `start.bat` (or launcher `.bat`) | Double-click launcher that starts the app using the bundled `python-embed` folder. |
| `python-embed/` | Portable Python setup so the tool runs without installing Python manually. |
| `config.json` *(auto-created)* | Remembers the last **Primary** and **Fallback** folder paths you picked with the Browse button. |

---

## How to Use

1. **Start the App:** Double-click the `.bat` launcher file. A black command window will open and the app will launch in your web browser automatically.
   - *Keep the black command window open while using the tool.*
2. **Upload Your Excel File:** Click **Upload Input Excel File (.xlsx)** and select your spreadsheet.
3. **Check Column Settings:**
   - **Style Number Column Letter:** Column where your style codes are listed (default: `A`).
   - **Image Target Column Letter:** Column where you want images placed (default: `B`).
   - **Start Processing From Row:** First row with data—skip headers (default: `2`).
4. **Pick an Insertion Mode:**
   - **Single Image Only:** Inserts at most **one** best image per row in the target column. Order of priority: Primary Exact → Secondary Contains → Secondary Variation → Primary Variation.
   - **Include All Variations:** Places multiple matching images side-by-side across columns:
     - Target column: Primary Exact match
     - Next column (+1): Secondary Contains match
     - Following columns (+2, +3, ...): All variation images
5. **Set Image Folders:**
   - Use the **Browse** buttons to pick your **Primary** and **Fallback** folders. Your choices are saved automatically in `config.json` for next time.
   - Uncheck **Enable Secondary / Fallback Search** if you only want to search the Primary folder (this makes scanning much faster).
6. **Run & Download:**
   - Click **Start Processing Images**.
   - Wait for the progress bar to finish.
   - Click **Download Updated Excel File** to save `styled_output.xlsx`.
   - Use the **All Records**, **Found Styles**, and **Missing Styles** tabs below to check which styles worked and which were missing or had image errors.

---

## Notes & Troubleshooting

- **Speed:** Folder scanning results are cached in memory so repeat runs with the same folder paths are much faster. Disabling the Fallback folder search also saves a lot of time if your subfolder drive is large or slow.
- **Network Drives:** If a Browse dialog seems slow, make sure you are connected to the office network/VPN so the default network paths are reachable.
- **Image Sizing:** Images are automatically scaled down to fit within `140 x 100` pixels with aspect ratio locked so they never look stretched in Excel.
- **Default Paths:** If `config.json` does not exist yet, the app uses these built-in default folders:
  - Primary: `\\192.168.6.152\ignetmain\F-Drive\Individuals\SALES-MKTG\500x500`
  - Fallback: `\\192.168.6.55\mwpict\LD`
- **Closing the App:** Close the browser tab and press any key or close the black command window to stop the tool.


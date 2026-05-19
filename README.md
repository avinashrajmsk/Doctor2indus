# 🏥 Avinash Pro Med-Care ERP

A complete pharmacy / medical store ERP system - single-file HTML application with **Supabase cloud sync**, **AI medicine scanning (Gemini)**, **real-time device sync via QR**, and **PDF receipt printing**.

🌐 **Live Website:** _(GitHub Pages link will appear here after deploy)_

---

## ✨ Features

| # | Section            | Description                                                                                                                                         |
|---|--------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------|
| 1 | **Entry Medicine** | Add / edit inventory. Smart stock logic: red row when `STOCK (A) ≤ STOCK (S)`. If `STOCK (S)` is empty, it defaults to **3**.                       |
| 2 | **Bill Generate**  | A4 print-ready receipt with UPI QR. Auto-deducts inventory after print.                                                                             |
| 3 | **Due Detail**     | Today's dues, Due History, Receipt Show. ✨ **NEW:** "💰 Paid" button — password-protected, supports **Total Pay** or **Partial Pay** with date logging. |
| 4 | **Note Medicine**  | Low-stock requirement list, password protected delete.                                                                                              |
| 5 | **Return Medicine**| Full / partial returns, refund auto-calculated, inventory restocked.                                                                                |
| 6 | **Connect QR**     | Show QR on one device → Scan on another → real-time sync. Scanning a medicine on the second device auto-adds it to the first device's inventory.    |
| 7 | **Admin Panel**    | Change username/password, test Supabase connection, view DB stats, force-sync local → cloud.                                                        |

### 🤖 AI Features (Gemini 2.0 Flash)
- **Scan to Add (Entry Medicine):** Point camera at a medicine package → AI auto-fills name, expiry, MRP, pack size, and type (Tablet / Strip / Bottle / Syrup / Injection / Needle).
- **Scan in Bill Generate:** Same scanner adds the product directly to the bill row.
- **Tablet detection:** Scanning the back of a strip auto-counts tablets in the pack.

### 🌐 Connectivity
- **Online/Offline indicator** in top bar.
- **Cloud sync status** indicator (Local / Syncing / Cloud ✓).
- All data is persisted in **Supabase** (PostgreSQL).

---

## 🚀 Setup Instructions

### 1. Run the Supabase SQL Setup (one time)

1. Open Supabase Dashboard → SQL Editor → New Query
   👉 https://xnbzwybxlxfuezbrgxbx.supabase.co
2. Copy the **entire** contents of `SUPABASE_SETUP.sql`
3. Paste and click **Run**
4. You should see `Setup completed successfully!`

### 2. Open the App
- Open `index.html` directly in browser **OR** visit the deployed GitHub Pages URL.
- **Default login:** `Avinash` / `Avinash` (change it from the Admin panel).

### 3. (Optional) Camera permissions
For **Connect QR** and **Scan Medicine**, the browser will ask for camera access — allow it.
> ⚠️ Camera requires **HTTPS** in production (GitHub Pages provides this automatically).

---

## 🔧 Configuration

All keys are pre-configured in `index.html`:

| Service           | Value                                                                                                                                                                                                                                                                                                                                                                |
|-------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Supabase URL**  | `https://xnbzwybxlxfuezbrgxbx.supabase.co`                                                                                                                                                                                                                                                                                                                           |
| **Supabase Key**  | (anon key included in code)                                                                                                                                                                                                                                                                                                                                          |
| **Gemini Model**  | `gemini-2.0-flash`                                                                                                                                                                                                                                                                                                                                                   |
| **Gemini Key**    | `AIzaSyDwRRd-QjrBwgV9p3fOL8rIf2H-ag2isLA`                                                                                                                                                                                                                                                                                                                            |

---

## 📊 Database Schema

| Table         | Purpose                                                                |
|---------------|------------------------------------------------------------------------|
| `inventory`   | All medicine entries (Entry Medicine table)                            |
| `receipts`    | Generated bills with items array (Bill Generate)                       |
| `dues`        | Due records with paid_amount + payment_history JSON                    |
| `notes`       | Requirement notes (low-stock alerts)                                   |
| `returns`     | Return log (refund tracking)                                           |
| `credentials` | Admin username/password                                                |

---

## 🎯 Stock Logic (as requested)

- `STOCK (A)` = Available stock you fill in
- `STOCK (S)` = Safety stock threshold
  - If empty → defaults to **3**
  - If filled → uses that number
- **Row turns RED** when `STOCK (A) ≤ STOCK (S)` (alert triggers Note Medicine)

---

## 📱 Connect QR Workflow

1. **Host Device** (your main computer/tablet): Open `Connect QR` → click **Show QR**
2. **Scanner Device** (a phone): Open the same site → `Connect QR` → click **Scan QR** → scan the host's QR
3. Both devices show "🟢 Connected"
4. On the scanner phone, open **Entry Medicine** → click **📷 Scan to Add (AI)**
5. Scan any medicine package → AI extracts data → click **✅ Add**
6. The host device instantly receives the medicine in its inventory (real-time via Supabase Realtime broadcast)

---

## 🛠️ Tech Stack

- Pure HTML/CSS/JS (single file)
- [Supabase JS v2](https://supabase.com/docs/reference/javascript) — auth, database, realtime
- [Gemini 2.0 Flash API](https://ai.google.dev/) — image analysis
- [qrcodejs](https://github.com/davidshimjs/qrcodejs) — QR generation
- [html5-qrcode](https://github.com/mebjas/html5-qrcode) — QR scanning
- Native `getUserMedia` — camera

---

## 📜 License
Made for Life Health Care, Maheshkhunt, Khagaria, Bihar.

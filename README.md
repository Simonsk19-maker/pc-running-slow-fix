<div align="center">

# 🐌 PC Running Slow? — Plain-English Fix Checklist

**A calm, step-by-step guide to speed up a slow Windows 10 or 11 PC — no jargon.**

<img src="https://img.shields.io/badge/For-Windows%2010%20%26%2011-0078D6?style=flat&logo=windows&logoColor=white" alt="Windows 10 & 11" />
<img src="https://img.shields.io/badge/Skill%20level-Beginner%20friendly-2ea44f?style=flat" alt="Beginner friendly" />
<img src="https://img.shields.io/badge/Cost-Free-2ea44f?style=flat" alt="Free" />

</div>

---

Is your PC slow, laggy, or taking an age to start up? **Don't panic — and don't rush to buy a new one.**
Work down this list from the top. Most slow PCs are fixed by the first few steps. 🙂

> 💡 **Tip:** try one thing at a time, then see if it's better. That way you learn what actually helped.

---

## ✅ Start here — the quick wins (5 minutes)

**1. Restart the PC properly.** 🔄
Not Sleep — a full **Restart** (Start → Power → Restart). If it's been on for days, this alone often fixes it.

**2. Check it's not just busy.** ⏳
Just after start-up, Windows is often doing updates in the background. Give it **10–15 minutes** and try again.

**3. Close what you're not using.** 🗂️
Too many browser tabs and open programs eat memory. Close the ones you don't need.

**4. Make sure it's plugged in (laptops).** 🔌
On battery, many laptops slow themselves down to save power. Plug in and set the power slider to **Best performance**.

---

## 🔎 Still slow? — find what's hogging it

**5. Open Task Manager.** 
Press **Ctrl + Shift + Esc**. Click the **Processes** tab, then click the **CPU**, **Memory** and **Disk** headings to sort.

- Something stuck at **90–100%**? That's your culprit — note its name.
- If **Disk** is always at 100%, that usually means an old hard drive (see step 9).

**6. Stop programs starting with Windows.** 🚀
Task Manager → **Startup apps** tab. Lots of programs load the moment you turn on the PC and slow the start-up.
Right-click anything you don't need at boot (chat apps, update helpers, game launchers) → **Disable**.
*(Leave anything that says Microsoft, or your antivirus, alone.)*

---

## 🧹 Free up space & tidy up

**7. Check your free disk space.** 💾
Open **This PC**. If your main drive (usually **C:**) is nearly full (red bar), that slows everything.
Aim to keep at least **10–15% free**.

**8. Clear the junk (safe & built-in).** 🧼
Settings → **System** → **Storage** → turn on **Storage Sense**, or run **Disk Cleanup** (search for it in Start).
This safely removes temp files, old updates and the recycle bin.

---

## 🩺 Deeper checks

**9. Old hard drive? This is the #1 cause.** 🪏
If the PC has an old spinning **hard drive (HDD)** instead of an **SSD**, it will feel slow no matter what.
**Fitting an SSD is the single biggest speed-up** — like a new PC for a fraction of the price.
*(Not sure which you have? The health-check script below tells you.)*

**10. Not enough memory (RAM).** 🧠
If Task Manager shows Memory near 100% with just a few programs open, the PC likely needs more RAM.
**4GB is too little today; 8GB is the comfortable minimum, 16GB is better.**

**11. Scan for malware.** 🦠
Open **Windows Security** → **Virus & threat protection** → **Quick scan**.
Slowness, pop-ups and fans running hard can all be signs of something nasty.

**12. Check for updates.** ⬆️
Settings → **Windows Update**. Install everything, restart, and also update your main programs.

---

## 🧯 Last resorts

- **Too many "cleaner" / "booster" apps?** Ironically these often *slow* PCs down. Remove them — Windows' own tools are enough.
- **Been slow since forever and nothing helps?** A clean reset (Settings → System → Recovery → **Reset this PC** → *Keep my files*) gives a fresh start. **Back up your files first.**

---

## 🆘 When to get help (or replace it)

Get a professional to look if:
- The PC is **very old** (roughly 8+ years) — an upgrade may cost more than it's worth.
- It **crashes, freezes or won't boot**.
- You're **not comfortable** opening it up to fit an SSD or RAM.

A good local shop can fit an **SSD + extra RAM** for far less than a new PC, and it'll feel brand new. 🙂

---

## 🖥️ Optional: the quick health-check script

Want the PC to tell you *what's* slowing it down? Run **`Slow-PC-Check.ps1`** (in this repo).
It's **read-only — it changes nothing**. It just reports:

- How long since the last restart
- Free disk space
- Whether you have an **SSD or an old hard drive**
- How much **RAM** you have and how much is in use
- How many **start-up programs** load with Windows
- The **top programs** using CPU and memory right now

**How to run it:**
1. Download `Slow-PC-Check.ps1`.
2. Right-click it → **Run with PowerShell**.
3. If it won't run, open **PowerShell** and type:
   `powershell -ExecutionPolicy Bypass -File .\Slow-PC-Check.ps1`

---

<div align="center">

### ⭐ Did this help?
A quick **star** helps other people find it too. 🙏
Part of [Simon's free IT tools](https://github.com/Simonsk19-maker) · [smashitit.co.uk](https://smashitit.co.uk)

</div>

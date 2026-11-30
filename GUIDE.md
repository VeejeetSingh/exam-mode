# 📚 Exam Mode (iPhone + iPad + Mac)

**Setup website (step-by-step, copy buttons ke saath):** https://veejeetsingh.github.io/exam-mode/

## Idea

Focus mode ki zaroorat nahi. Asli switch ek chhoti si file hai, **iCloud Drive/Shortcuts/exam.txt**, jisme `ON` ya `OFF` likha hota hai.

```
"Exam Mode" shortcut  →  exam.txt (ON/OFF)  →  iPhone: app khulte hi Home Screen
   (switch)                (iCloud me)          Mac:    sites block + games band
```

| Jab ON | Kya hota hai |
|---|---|
| Instagram / YouTube / Snapchat / games ka app | Kholte hi Home Screen pe wapas |
| Instagram / YouTube Safari me | Reels, Explore, Shorts gayab (hamesha) |
| Mac | Social sites block, Steam/Discord/games har 20 sec me band |

---

## 1. Switch: "Exam Mode" shortcut

Shortcuts → **+** → naam `Exam Mode`:

```
Get File from Folder   Folder: Shortcuts · Path: exam.txt · Error If Not Found: OFF
Get Text from Input
If  Text  contains  ON
    Text: OFF
    Save File  → Ask Where: OFF · Subpath: exam.txt · Overwrite: ON
    Show Notification: "Exam Mode OFF. Break le le."
Otherwise
    Text: ON
    Save File  → Ask Where: OFF · Subpath: exam.txt · Overwrite: ON
    Show Notification: "Exam Mode ON. Padhai shuru 📚"
End If
```

Ek baar chalao, permission pe **Always Allow**. Check: Files → iCloud Drive → Shortcuts → `exam.txt`.

## 2. Switch ek tap pe

- **Control Centre** (iOS 18): + → Add a Control → Shortcuts → Exam Mode
- **Back Tap**: Settings → Accessibility → Touch → Back Tap → Double Tap → Exam Mode
- **Action Button**, **Home Screen**, ya **"Hey Siri, Exam Mode"**

## 3. Blocker automation

**iOS 27:** Automation tab hat gaya hai. Shortcuts → **+** → naam `Exam Blocker` → action search me **App** → trigger **"When [app] is opened"** → apps select karo → neeche wale actions add karo. "Ask before running" jaisa option dikhe to OFF. Ya **Describe a Shortcut** me website wala text paste karo.

**Purana iOS (18):** Shortcuts → Automation → **+** → **App** → apps choose karo → **Is Opened**, **Run Immediately**, Notify OFF → New Blank Automation:

```
Get File from Folder   Shortcuts · exam.txt · Error If Not Found: OFF
Get Text from Input
If  Text  contains  ON
    Show Notification: "Exam Mode ON hai bhai. Padh le 📚"
    Go to Home Screen
End If
```

⚠️ Automation ke andar ▶︎ dabake **ek baar khud chalao** aur permission do, warna chupchap fail hota hai.

## 4. Reels / Shorts (Safari)

App Store → **Userscripts** → Safari Extensions me ON → ye links Safari me kholke Install:

- https://veejeetsingh.github.io/exam-mode/userscripts/no-reels-instagram.user.js
- https://veejeetsingh.github.io/exam-mode/userscripts/no-shorts-youtube.user.js

## 5. Mac (optional)

Terminal me:

```bash
curl -fsSL https://veejeetsingh.github.io/exam-mode/mac/install.sh | sudo bash
```

Ye `exam-mode` command install karta hai aur background checker lagata hai jo har 20 sec `exam.txt` padhta hai.

- `exam-mode status`: switch aur blocking ki state
- `sudo exam-mode on` / `sudo exam-mode off`: Mac se seedha
- Sites/apps ki list: `sudo nano /usr/local/bin/exam-mode` (top pe `BLOCK_SITES`, `BLOCK_APPS`)

Agar Mac file padh na paye (`cat /var/log/exam-mode.log` me "permission"): System Settings → Privacy & Security → Full Disk Access → `/bin/bash` add karo.

## Hard lock (optional, par sabse strong)

- Screen Time passcode **dost se daalwao**
- App Limits → Social + Games → 1 min → Block at End of Limit
- Content & Privacy → Deleting Apps: Don't Allow

All the best for end sems 💪

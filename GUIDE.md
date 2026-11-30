# 📚 Exam Mode: Apple ecosystem setup (iPhone + iPad + Mac)

**Idea:** ek hi **"Exam" Focus** hai. iPhone pe on karo to Mac/iPad pe bhi apne aap on ho jaata hai. Jab tak ye on rahega:

| Cheez | Kya hoga |
|---|---|
| Instagram / YouTube / Snapchat / games ka app | Kholte hi wapas Home Screen pe phek dega |
| Instagram web (Safari) | Reels + Explore gayab, DMs chalenge |
| YouTube web (Safari) | Shorts + home feed gayab, lectures/search chalenge |
| Mac | Social sites block, games/Discord/Steam har 15 sec me band |
| Screen Time | Social + Games pe hard lock, passcode dost ke paas |

> ⚠️ Seedhi baat: Apple kisi ko bhi Instagram app ke *andar* sirf Reels band karne nahi deta, YouTube app me sirf Shorts bhi nahi. Isliye plan ye hai: **apps poori tarah band, aur kaam ki cheez (DMs, lectures) Safari me bina reels/shorts ke.**

---

## Step 1: "Exam" Focus banao (iPhone)

1. **Settings → Focus → +** → **Custom** → naam `Exam` → icon 📚
2. **Notifications → Apps**: sirf kaam ke apps allow karo (Notes, Notion, Google Classroom, Phone)
3. **Customize Screens → Home Screen**: ek page chuno jisme sirf study apps hain (pehle ek naya page bana lo)
4. **Settings → Focus → Share Across Devices: ON** ✅ (isi se Mac/iPad sync hoga)

Control Centre se ek tap me on/off. Chahe to **Set a Schedule** se exam time pe apne aap on kara lo.

---

## Step 2: Apps kholte hi bahar phenko (Shortcuts automation)

**Shortcuts app → Automation → + (New Automation) → App**

1. **Choose** → Instagram, YouTube, Snapchat, Facebook, X, Reddit, saare games select karo
2. **Is Opened** ✅ → **Run Immediately** ✅ (ye zaroori hai, warna har baar puchega) → **Next** → **New Blank Automation**
3. Ye actions daalo:
   ```
   Get Current Focus
   If  [Current Focus]  has any value        ← (ya Name "is" Exam, agar option dikhe)
       Show Notification  "Exam Mode ON hai bhai. Padh le 📚"
       Go to Home Screen
   End If
   ```
4. Done.

**Simple wala option:** agar If wala jhanjhat na ho to sirf `Show Notification` + `Go to Home Screen` daal do, aur exam ke baad is automation ka toggle off kar dena.

---

## Step 3: Safari me Reels/Shorts hatao (Userscripts)

Is folder me 2 scripts hain:
- [`userscripts/no-reels-instagram.user.js`](userscripts/no-reels-instagram.user.js): Reels + Explore hatata hai, `/reels` khulte hi DMs pe bhej deta hai
- [`userscripts/no-shorts-youtube.user.js`](userscripts/no-shorts-youtube.user.js): Shorts hatata hai, `/shorts` khulte hi Subscriptions pe bhej deta hai

**Setup:**
1. App Store se **"Userscripts"** (free, open-source) install karo
2. App kholo → **Set Userscripts Directory** → iCloud Drive me `Userscripts` folder chuno
3. Dono `.js` files us folder me daalo (PC se: icloud.com → iCloud Drive pe upload, ya khud ko email karke Files me save)
4. **Settings → Apps → Safari → Extensions → Userscripts → ON**, aur **All Websites → Allow**
5. Ab Instagram/YouTube **Safari me** kholo (app nahi)

Settings badalni hai to script ke top pe:
- `BLOCK_EXPLORE = false` → Instagram Explore wapas aa jayega
- `HIDE_HOME_FEED = false` → YouTube home feed wapas

> Ye scripts hamesha chalti hain, sirf exam mode me nahi. Reels/Shorts kabhi nahi dikhenge, jo exam ke baad bhi accha hai 😄

---

## Step 4: Hard lock (Screen Time), taaki khud se bhi bypass na ho

1. **Settings → Screen Time → Lock Screen Time Settings** → passcode **dost/roommate se daalwao**, tum mat dekho
2. **App Limits → Add Limit** → **Social** + **Games** + **Entertainment** → **1 min** → **Block at End of Limit: ON**
3. **Content & Privacy Restrictions → App Store Purchases → Deleting Apps: Don't Allow** (delete-reinstall wala jugaad band)
4. Optional: **Downtime** → exam ke time ka schedule → **Always Allowed** me sirf study apps

Screen Time bhi **Share Across Devices** se Mac/iPad pe lagu ho jaata hai.

---

## Step 5: Mac setup

### 5a. Script install (Terminal me, ek baar)
Script ko Mac pe copy karo (AirDrop/iCloud), phir:
```bash
sudo cp exam-mode.sh /usr/local/bin/exam-mode
sudo chown root:wheel /usr/local/bin/exam-mode
sudo chmod 755 /usr/local/bin/exam-mode
```
Har baar password na maange, isliye:
```bash
echo "$(whoami) ALL=(root) NOPASSWD: /usr/local/bin/exam-mode" | sudo tee /etc/sudoers.d/exammode
sudo chmod 440 /etc/sudoers.d/exammode
```
Test: `sudo exam-mode on` → instagram.com nahi khulega. `sudo exam-mode off` → wapas normal.

Kaunsi sites/apps block karni hain, wo script ke top pe `BLOCK_SITES` aur `BLOCK_APPS` me edit karo (`sudo nano /usr/local/bin/exam-mode`).

### 5b. Focus ke saath auto-chalao
**Shortcuts app (Mac) → Automation → New Automation → Focus → Exam → "When Turning On"**
→ action **Run Shell Script**: `sudo /usr/local/bin/exam-mode on`

Ek aur automation **"When Turning Off"** → `sudo /usr/local/bin/exam-mode off`

Ab iPhone pe Exam Focus on karo → Mac pe bhi sab block. 🔥

### 5c. Mac Safari me bhi Reels/Shorts hatao
Mac App Store se **Userscripts** → wahi do `.js` files → Safari → Settings → Extensions → enable.
(Chrome use karte ho to **Tampermonkey** extension me same scripts paste karo.)

---

## Step 6: Exam Mode switch (online page)

Link: https://claude.ai/artifact/KVVgCASrWe5G7SwFCjADMa

1. Shortcuts app me do shortcuts banao: `Exam On` (Set Focus → Exam → Turn On) aur `Exam Off` (Set Focus → Exam → Turn Off)
2. Link Safari me kholo → Share → **Add to Home Screen**
3. Switch on karo → **"iPhone/Mac pe Focus lagao"** button dabao → Focus lag jayega
4. Page tera timer, aaj aur is hafte ki padhai track karta hai, aur iPhone aur Mac pe sync rehta hai

---

## Daily routine
1. Padhai shuru → Exam Mode page ka switch ON (ya Control Centre → **Exam** 📚)
2. Sab block. Lecture chahiye → Safari me YouTube (Shorts nahi dikhenge)
3. Break → Focus off → Mac pe sites wapas

All the best for end sems bhai 💪

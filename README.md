# PAFS - Perks, Attributes, Skills & RAM for Sale

A lightweight, highly configurable progression and economy overhaul for **Cyberpunk 2077 (2.0+ & Phantom Liberty)** that adds **Perk Point Shards**, **Attribute Point Shards**, **Cyberware Capacity Shards**, **Cyberware RAM Shards**, **5-Tier Skill Progression Shards**, and **Permanent Health Food** to vendor inventories across Night City and Dogtown.

Complete with real-time in-game Mod Settings, authentic CDPR localization & icons, strict cap protections, and safe, save-friendly injection.

> [!NOTE]
> **⚡ Instant & Seamless Stocking:** Unlike older versions, you no longer need to skip 24 in-game hours for items to appear! Thanks to dynamic vendor stock synchronization, items are populated the very instant you open any vendor menu, even on pre-existing save files.*

---

## ✨ Features

### 1. Progression Items in Vendor Stocks
* **Perk Point Shard:** Grants +1 Perk Point instantly upon purchase or use.
* **Attribute Point Shard:** Grants +1 Attribute Point instantly upon purchase or use.
* **Cyberware Capacity Shard:** Permanently increases Cyberware Capacity (Humanity).  
  * *Cap Protection:* Automatically stops selling once the engine hard cap of **450 Capacity** is reached.
  * *Configurable Bonus:* Adjustable from +1 to +25 capacity per shard (default: +5).
* **Cyberware RAM Shard:** Permanently increases maximum Cyberware RAM.  
  * *Cap Protection:* Automatically stops selling once the configured hard-cap is reached (default: **50 RAM**, adjustable from 30 to 64).
  * *Configurable Bonus:* Adjustable from +1 to +4 RAM per shard (default: +1).
  * *Authentic Presentation:* Uses CDPR's native frontal cortex RAM upgrade icon and authentic Cyberware localization keys.
* **Skill Progression Shards (5 Skills $\times$ 5 Tiers):**  
  * Grants progression XP directly to **Solo**, **Shinobi**, **Engineer**, **Netrunner**, or **Headhunter**.
  * Features authentic CDPR localization keys and unique skillbook icons for each discipline.
  * *Cap Protection:* Vendors stop stocking shards for any skill that has reached the maximum level of **60**.
  * *Dynamic Tier Selection:* Switch the active tier on the fly via Mod Settings:
    * **Tier 1 (Basic):** +500 XP
    * **Tier 2 (Balanced - Default):** +1,000 XP
    * **Tier 3 (Advanced):** +2,000 XP
    * **Tier 4 (Expert):** +3,500 XP
    * **Tier 5 (Master):** +5,000 XP
* **Permanent Health Food (+7 Max Health):**  
  * Permanently increases V's maximum health pool by +7 per unit, mirroring Phantom Liberty's iconic consumables.
  * Fully uncapped multi-purchase support enabled by default.

---

### 2. Lore-Friendly & Flexible Vendor Distribution
Configure which stores carry specific items or choose a lore-accurate distribution:

* **Skill Shard Distribution:**
  * **Specialized (Lore-Friendly - Default):**
    * *Gunsmiths & Firearms Shops:* Solo, Shinobi, Engineer, Headhunter.
    * *Melee Weapon Trainers (Coach Fred, etc.):* Solo, Shinobi, Headhunter.
    * *Ripperdocs:* Solo (Body chrome), Shinobi (Reflexes chrome), Headhunter (Cool/Stealth chrome).
    * *Netrunners & Tech Stores:* Netrunner daemons and Engineer hardware.
    * *Pharmacies / Medpoints:* Solo (Steroid stims) and Headhunter (Focus stims).
    * *Black Market Dealer (Michał Kiciński in Dogtown Stadium):* Stocks all 5 skill shards!
  * **Ripperdocs & Netrunners Only:** Concentrates progression items in tech and cyber clinics.
  * **All Enabled PAFS Vendors:** Stocks available skills everywhere PAFS items appear.
* **Perk & Attribute Shard Distribution:**
  * **Standard Shops (Recommended - Default):** Sold across Weapons, Ripperdocs, Netrunners, and Junk vendors (excludes diners, food/drink stalls, pharmacies, and clothing stores).
  * **All Enabled PAFS Vendors:** Sold at every enabled merchant category in Category 4 (including Food, Medical & Clothing).
* **Cyberware Capacity Distribution:**
  * **Ripperdocs Only (Recommended - Default):** Restricts capacity shards to Ripperdoc clinics and the Dogtown Stadium dealer.
  * **All Enabled PAFS Vendors:** Sold at all enabled stores.
* **Cyberware RAM Shard Distribution:**
  * **Netrunners Only (Recommended - Default):** Restricts RAM shards to Netrunner specialists, tech stores, and the Dogtown Stadium dealer.
  * **Netrunners & Ripperdocs:** Available at both Netrunner shops and cyberware clinics across Night City.
  * **All Enabled PAFS Vendors:** Sold at all enabled stores.
* **Permanent Health Food Distribution:**
  * **Food Vendors Only (Recommended - Default):** Available at diners, noodle kiosks, street food stalls, and nightlife bars.
  * **Food Vendors & Medical Clinics:** Sold at food stalls and medical / pharmacy clinics.
  * **All Enabled PAFS Vendors:** Sold across all enabled merchant categories.

---

### 3. Dynamic HUD Feedback & Multi-Purchase Support
* **Multi-Stack Purchases:** Buy 1, 5, or 20 shards in bulk (with the buy slider automatically clamped to remaining Capacity, RAM, and Level 60 headroom); the mod atomically removes the items from your backpack and applies the points sequentially on the exact same frame.
* **Scaled HUD Notifications:** The on-screen popup dynamically calculates and displays the exact total bonus gained (e.g., buying 3 Health Foods displays `+21 Max Health`; buying 5 Tier 2 shards displays `+5,000 XP`).
* **Zero Inventory Clutter:** Consumables apply immediately upon purchase, preventing ghost items, duplicate entries, or backpack clutter.

---

### 4. Real-Time In-Game Economy & Mod Settings
Switch between pre-balanced pricing presets on the fly or customize individual sliders from 0 to 150,000 E$:

| Item Type | Casual Preset | Balanced Preset (Default) | Expensive Preset | Custom Slider |
| :--- | :--- | :--- | :--- | :--- |
| **Perk Point Shard** | 3,500 E$ | 20,000 E$ | 50,000 E$ | 0 – 100,000 E$ |
| **Attribute Point Shard** | 5,000 E$ | 30,000 E$ | 65,000 E$ | 0 – 100,000 E$ |
| **Cyberware Capacity Shard** | 4,000 E$ | 25,000 E$ | 55,000 E$ | 0 – 100,000 E$ |
| **Cyberware RAM Shard (+1 RAM)** | 8,000 E$ | 35,000 E$ | 75,000 E$ | 0 – 150,000 E$ |
| **Permanent Health Food (+7 HP)** | 2,500 E$ | 10,000 E$ | 30,000 E$ | 0 – 100,000 E$ |
| **Skill Shards (Tier 1: +500 XP)** | 1,500 E$ | 6,000 E$ | 15,000 E$ | Flat Slider |
| **Skill Shards (Tier 2: +1,000 XP)** | 3,000 E$ | 12,000 E$ | 28,000 E$ | Flat Slider |
| **Skill Shards (Tier 3: +2,000 XP)** | 5,500 E$ | 22,000 E$ | 45,000 E$ | Flat Slider |
| **Skill Shards (Tier 4: +3,500 XP)** | 8,500 E$ | 35,000 E$ | 60,000 E$ | Flat Slider |
| **Skill Shards (Tier 5: +5,000 XP)** | 12,000 E$ | 50,000 E$ | 75,000 E$ | Flat Slider |

---

### 5. Robust & Safe Architecture
* **Single-Stack Clamping & Auto-Deduplication:** Dynamic vendor stock synchronization (`SyncPAFSItemStock`) strictly caps vendor stock at 60 units and erases duplicate stacks, completely preventing the inventory-doubling bug across all item types.
* **Non-Store Interactable Guards:** Early-exit optimization skips stock loops for Drop Points and Vending Machines, ensuring zero CPU overhead on world interactions.
* **Pure TweakDB & Redscript Integration:** Does not mutate permanent save file schemas or create orphaned script records. Completely safe to install or uninstall mid-playthrough.

---

## 📋 Requirements

Ensure the following core framework mods are installed and updated for your game version:

1. [RED4ext](https://github.com/WopsS/RED4ext) (v1.13+)
2. [Redscript](https://github.com/jac3km4/redscript) (v0.5+)
3. [TweakXL](https://github.com/psiberx/cp2077-tweak-xl) (v1.8+)
4. [Mod Settings](https://github.com/jackhumbert/mod_settings) (v0.2+)

---

## 📥 Installation

### Method 1: Vortex / Mod Manager (Recommended)
Download and install the release archive through Vortex or your preferred mod manager.

### Method 2: Manual Installation
1. Download the latest release `.zip`.
2. Extract the files into your Cyberpunk 2077 root directory:
   ```text
   Cyberpunk 2077/
   └── r6/
       ├── scripts/
       │   └── PAFS/
       │       └── PAFS.reds
       └── tweaks/
           └── PAFS/
               └── pafs.yaml
   ```

### Method 3: WolvenKit
1. Open the project folder or clone this repository.
2. Open `PAFS.cpmodproj` in [WolvenKit](https://github.com/WolvenKit/WolvenKit).
3. Click **Install**.


---

## 🗑️ Uninstallation

Delete the following directories from your Cyberpunk 2077 installation:
* `Cyberpunk 2077/r6/scripts/PAFS/`
* `Cyberpunk 2077/r6/tweaks/PAFS/`

*(Because this mod does not alter permanent save file structures, uninstalling is safe at any time).*

---

## ⚙️ Mod Settings Overview

Open Cyberpunk 2077 $\rightarrow$ Pause Menu $\rightarrow$ **Mod Settings** $\rightarrow$ **PAFS - Perks & Attributes for Sale**:

* **Category 1: Pricing** — Quick preset selector (`Casual`, `Balanced (Default)`, `Expensive`, or `Custom`); selecting `Custom` dynamically reveals all 6 price sliders (0 to 150,000 E$).
* **Category 2: Item Availability** — Independent toggles for Perk Shards, Attribute Shards, Capacity Shards, Cyberware RAM Shards, and Permanent Health Food, each dynamically showing its distribution selector and shard sliders only while enabled.
* **Category 3: Skill Progression Shards** — Master toggle that dynamically reveals Tier selection (T1 through T5) and Distribution mode (`Specialized`, `Ripperdocs & Netrunners`, `All Vendors`) when enabled.
* **Category 4: Vendor Availability** — Granular global opt-out toggles (all enabled by default): Weapons, Ripperdocs, Netrunners & Trainers, Junk Shops & Kiosks, Food & Bars, Pharmacies, and Clothing Stores.

---

## 📜 License

This project is open-source under the [MIT License](LICENSE).

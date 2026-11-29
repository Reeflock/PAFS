// =================================================================
// PAFS - Perks & Attributes for Sale
// Real-Time Dynamic In-Game Mod Settings & Safe Native Transaction Core
// =================================================================

public enum PAFSPricePreset {
    Casual = 0,
    Balanced = 1,
    Expensive = 2,
    Custom = 3
}

public enum PAFSCWDistribution {
    RipperdocsOnly = 0,
    AllVendors = 1
}

public enum PAFSSkillShardTier {
    Tier1 = 0,
    Tier2 = 1,
    Tier3 = 2,
    Tier4 = 3,
    Tier5 = 4
}

public enum PAFSSkillDistribution {
    Specialized = 0,
    RipperdocsAndNetrunners = 1,
    AllVendors = 2
}

public enum PAFSRAMDistribution {
    NetrunnersOnly = 0,
    RipperdocsAndNetrunners = 1,
    AllVendors = 2
}

public enum PAFSFoodDistribution {
    FoodVendorsOnly = 0,
    FoodAndMedical = 1,
    AllVendors = 2
}

public enum PAFSNeuralDistribution {
    LoreFriendly = 0,
    AllVendors = 1
}

public class PAFSSettings extends ScriptableSystem {
    // -------------------------------------------------------------
    // Category 1: Pricing (Preset & Conditional Custom Sliders)
    // -------------------------------------------------------------
    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Pricing")
    @runtimeProperty("ModSettings.category.order", "1")
    @runtimeProperty("ModSettings.displayName", "Price Preset")
    @runtimeProperty("ModSettings.description", "Quick economy scale (Casual, Balanced, Expensive). Select 'Custom' to reveal price sliders below.")
    @runtimeProperty("ModSettings.displayValues.Casual", "Casual Preset")
    @runtimeProperty("ModSettings.displayValues.Balanced", "Balanced Preset (Default)")
    @runtimeProperty("ModSettings.displayValues.Expensive", "Expensive Preset")
    @runtimeProperty("ModSettings.displayValues.Custom", "Custom (Use Advanced Sliders)")
    public let pricePreset: PAFSPricePreset = PAFSPricePreset.Balanced;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Pricing")
    @runtimeProperty("ModSettings.category.order", "1")
    @runtimeProperty("ModSettings.displayName", "Perk Shard Price")
    @runtimeProperty("ModSettings.description", "Price in E$ for +1 Perk Point shard. (Custom preset only)")
    @runtimeProperty("ModSettings.step", "500")
    @runtimeProperty("ModSettings.min", "0")
    @runtimeProperty("ModSettings.max", "100000")
    @runtimeProperty("ModSettings.dependency", "pricePreset=Custom")
    public let perkShardPrice: Int32 = 20000;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Pricing")
    @runtimeProperty("ModSettings.category.order", "1")
    @runtimeProperty("ModSettings.displayName", "Attribute Shard Price")
    @runtimeProperty("ModSettings.description", "Price in E$ for +1 Attribute Point shard. (Custom preset only)")
    @runtimeProperty("ModSettings.step", "500")
    @runtimeProperty("ModSettings.min", "0")
    @runtimeProperty("ModSettings.max", "100000")
    @runtimeProperty("ModSettings.dependency", "pricePreset=Custom")
    public let attributeShardPrice: Int32 = 30000;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Pricing")
    @runtimeProperty("ModSettings.category.order", "1")
    @runtimeProperty("ModSettings.displayName", "Capacity Shard Price")
    @runtimeProperty("ModSettings.description", "Price in E$ for Cyberware Capacity shard. (Custom preset only)")
    @runtimeProperty("ModSettings.step", "500")
    @runtimeProperty("ModSettings.min", "0")
    @runtimeProperty("ModSettings.max", "100000")
    @runtimeProperty("ModSettings.dependency", "pricePreset=Custom")
    public let cwCapacityShardPrice: Int32 = 25000;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Pricing")
    @runtimeProperty("ModSettings.category.order", "1")
    @runtimeProperty("ModSettings.displayName", "Skill Shard Price")
    @runtimeProperty("ModSettings.description", "Flat price in E$ for Skill Progression shards. (Custom preset only)")
    @runtimeProperty("ModSettings.step", "500")
    @runtimeProperty("ModSettings.min", "0")
    @runtimeProperty("ModSettings.max", "100000")
    @runtimeProperty("ModSettings.dependency", "pricePreset=Custom")
    public let skillShardPrice: Int32 = 12000;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Pricing")
    @runtimeProperty("ModSettings.category.order", "1")
    @runtimeProperty("ModSettings.displayName", "Health Food Price")
    @runtimeProperty("ModSettings.description", "Price in E$ for Permanent Health Food (+7 HP). (Custom preset only)")
    @runtimeProperty("ModSettings.step", "500")
    @runtimeProperty("ModSettings.min", "0")
    @runtimeProperty("ModSettings.max", "100000")
    @runtimeProperty("ModSettings.dependency", "pricePreset=Custom")
    public let healthFoodPrice: Int32 = 10000;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Pricing")
    @runtimeProperty("ModSettings.category.order", "1")
    @runtimeProperty("ModSettings.displayName", "RAM Shard Price")
    @runtimeProperty("ModSettings.description", "Price in E$ for Cyberware RAM Shard. (Custom preset only)")
    @runtimeProperty("ModSettings.step", "1000")
    @runtimeProperty("ModSettings.min", "0")
    @runtimeProperty("ModSettings.max", "150000")
    @runtimeProperty("ModSettings.dependency", "pricePreset=Custom")
    public let ramShardPrice: Int32 = 35000;

    // -------------------------------------------------------------
    // Category 2: Item Availability
    // -------------------------------------------------------------
    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Perk Point Shards")
    @runtimeProperty("ModSettings.description", "Stock +1 Perk Point shards in shops. Learned instantly upon purchase.")
    public let enablePerkShards: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Perk Shard Distribution")
    @runtimeProperty("ModSettings.description", "Excludes Food, Medical & Clothing: Combat, Ripperdocs, Netrunners & Junk only. | All Enabled: All merchant categories enabled in Vendor Availability.")
    @runtimeProperty("ModSettings.displayValues.LoreFriendly", "Standard Shops (Recommended)")
    @runtimeProperty("ModSettings.displayValues.AllVendors", "All Enabled PAFS Vendors")
    @runtimeProperty("ModSettings.dependency", "enablePerkShards")
    public let perkDistribution: PAFSNeuralDistribution = PAFSNeuralDistribution.LoreFriendly;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Attribute Point Shards")
    @runtimeProperty("ModSettings.description", "Stock +1 Attribute Point shards in shops. Learned instantly upon purchase.")
    public let enableAttributeShards: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Attribute Shard Distribution")
    @runtimeProperty("ModSettings.description", "Excludes Food, Medical & Clothing: Combat, Ripperdocs, Netrunners & Junk only. | All Enabled: All merchant categories enabled in Vendor Availability.")
    @runtimeProperty("ModSettings.displayValues.LoreFriendly", "Standard Shops (Recommended)")
    @runtimeProperty("ModSettings.displayValues.AllVendors", "All Enabled PAFS Vendors")
    @runtimeProperty("ModSettings.dependency", "enableAttributeShards")
    public let attributeDistribution: PAFSNeuralDistribution = PAFSNeuralDistribution.LoreFriendly;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Cyberware Capacity Shards")
    @runtimeProperty("ModSettings.description", "Stock Cyberware Capacity shards in shops. Stops selling when cap is reached.")
    public let enableCWCapacityShards: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Capacity Shard Distribution")
    @runtimeProperty("ModSettings.description", "Ripperdocs Only restricts shards to clinics & Dogtown Stadium. All Vendors sells everywhere.")
    @runtimeProperty("ModSettings.displayValues.RipperdocsOnly", "Ripperdocs Only (Recommended)")
    @runtimeProperty("ModSettings.displayValues.AllVendors", "All Enabled PAFS Vendors")
    @runtimeProperty("ModSettings.dependency", "enableCWCapacityShards")
    public let cwDistribution: PAFSCWDistribution = PAFSCWDistribution.RipperdocsOnly;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Capacity Bonus per Shard")
    @runtimeProperty("ModSettings.description", "Capacity granted per shard (+1 to +25). Clamped at cap when enforced.")
    @runtimeProperty("ModSettings.step", "1")
    @runtimeProperty("ModSettings.min", "1")
    @runtimeProperty("ModSettings.max", "25")
    @runtimeProperty("ModSettings.dependency", "enableCWCapacityShards")
    public let cwCapacityBonus: Int32 = 5;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Enable Cyberware Capacity limit")
    @runtimeProperty("ModSettings.description", "Stop selling and clamp bonus at the game's Humanity cap (auto-detects cap mods). Disable as a fallback.")
    @runtimeProperty("ModSettings.dependency", "enableCWCapacityShards")
    public let enforceCWCap: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Cyberware RAM Shards")
    @runtimeProperty("ModSettings.description", "Stock Cyberware RAM shards in shops. Stops selling when cap is reached.")
    public let enableRAMShards: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "RAM Shard Distribution")
    @runtimeProperty("ModSettings.description", "Netrunners Only: Netrunner shops & Dogtown Stadium. | Netrunners & Ripperdocs: Netrunner shops and Ripperdocs. | All Enabled: All merchant categories enabled in Vendor Availability.")
    @runtimeProperty("ModSettings.displayValues.NetrunnersOnly", "Netrunners Only (Recommended)")
    @runtimeProperty("ModSettings.displayValues.RipperdocsAndNetrunners", "Netrunners & Ripperdocs")
    @runtimeProperty("ModSettings.displayValues.AllVendors", "All Enabled PAFS Vendors")
    @runtimeProperty("ModSettings.dependency", "enableRAMShards")
    public let ramDistribution: PAFSRAMDistribution = PAFSRAMDistribution.NetrunnersOnly;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "RAM Bonus per Shard")
    @runtimeProperty("ModSettings.description", "Amount of Max RAM granted per shard consumed (Default: 1).")
    @runtimeProperty("ModSettings.step", "1")
    @runtimeProperty("ModSettings.min", "1")
    @runtimeProperty("ModSettings.max", "4")
    @runtimeProperty("ModSettings.dependency", "enableRAMShards")
    public let ramBonus: Int32 = 1;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "RAM Hard-Cap")
    @runtimeProperty("ModSettings.description", "Maximum RAM limit. Vendors stop stocking shards once V reaches this cap (Default: 50).")
    @runtimeProperty("ModSettings.step", "1")
    @runtimeProperty("ModSettings.min", "30")
    @runtimeProperty("ModSettings.max", "64")
    @runtimeProperty("ModSettings.dependency", "enableRAMShards")
    public let ramCap: Int32 = 50;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Enforce RAM Cap")
    @runtimeProperty("ModSettings.description", "Stop selling and clamp bonus at the RAM Hard-Cap limit. Disable to allow unlimited RAM.")
    @runtimeProperty("ModSettings.dependency", "enableRAMShards")
    public let enforceRAMCap: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Permanent Health Food")
    @runtimeProperty("ModSettings.description", "Stock Permanent Health Food (+7 Max Health) in shops.")
    public let enableHealthFood: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Item Availability")
    @runtimeProperty("ModSettings.category.order", "2")
    @runtimeProperty("ModSettings.displayName", "Health Food Distribution")
    @runtimeProperty("ModSettings.description", "Food Vendors Only: Diners, bars, food kiosks, and street food stalls. | Food & Medical: Food stalls and Medical / Pharma clinics. | All Enabled: All merchant categories enabled in Vendor Availability.")
    @runtimeProperty("ModSettings.displayValues.FoodVendorsOnly", "Food Vendors Only (Recommended)")
    @runtimeProperty("ModSettings.displayValues.FoodAndMedical", "Food Vendors & Medical Clinics")
    @runtimeProperty("ModSettings.displayValues.AllVendors", "All Enabled PAFS Vendors")
    @runtimeProperty("ModSettings.dependency", "enableHealthFood")
    public let foodDistribution: PAFSFoodDistribution = PAFSFoodDistribution.FoodVendorsOnly;

    // -------------------------------------------------------------
    // Category 3: Skill Progression Shards
    // -------------------------------------------------------------
    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Skill Progression Shards")
    @runtimeProperty("ModSettings.category.order", "3")
    @runtimeProperty("ModSettings.displayName", "Skill Progression Shards")
    @runtimeProperty("ModSettings.description", "Stock custom skill shards (Solo, Shinobi, etc.). Stops selling capped skills (Lvl 60).")
    public let enableSkillShards: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Skill Progression Shards")
    @runtimeProperty("ModSettings.category.order", "3")
    @runtimeProperty("ModSettings.displayName", "Skill Shard Tier")
    @runtimeProperty("ModSettings.description", "Shard quality & XP: T1 (+500) | T2 (+1k) | T3 (+2k) | T4 (+3.5k) | T5 (+5k XP).")
    @runtimeProperty("ModSettings.displayValues.Tier1", "Tier 1: Basic (+500 XP)")
    @runtimeProperty("ModSettings.displayValues.Tier2", "Tier 2: Balanced (+1,000 XP) [Default]")
    @runtimeProperty("ModSettings.displayValues.Tier3", "Tier 3: Advanced (+2,000 XP)")
    @runtimeProperty("ModSettings.displayValues.Tier4", "Tier 4: Expert (+3,500 XP)")
    @runtimeProperty("ModSettings.displayValues.Tier5", "Tier 5: Master (+5,000 XP)")
    @runtimeProperty("ModSettings.dependency", "enableSkillShards")
    public let skillTier: PAFSSkillShardTier = PAFSSkillShardTier.Tier2;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Skill Progression Shards")
    @runtimeProperty("ModSettings.category.order", "3")
    @runtimeProperty("ModSettings.displayName", "Skill Shard Distribution")
    @runtimeProperty("ModSettings.description", "Specialized: Guns & Melee vendors stock combat skills | Rippers: chrome | Netrunners: hacks | Meds: stims | All 5 in Dogtown.")
    @runtimeProperty("ModSettings.displayValues.Specialized", "Specialized Vendors (Lore-Friendly)")
    @runtimeProperty("ModSettings.displayValues.RipperdocsAndNetrunners", "Ripperdocs & Netrunners Only")
    @runtimeProperty("ModSettings.displayValues.AllVendors", "All Enabled PAFS Vendors")
    @runtimeProperty("ModSettings.dependency", "enableSkillShards")
    public let skillDistribution: PAFSSkillDistribution = PAFSSkillDistribution.Specialized;

    // -------------------------------------------------------------
    // Category 4: Vendor Availability
    // -------------------------------------------------------------
    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Vendor Availability")
    @runtimeProperty("ModSettings.category.order", "4")
    @runtimeProperty("ModSettings.displayName", "Weapon Vendors")
    @runtimeProperty("ModSettings.description", "Firearms, melee weapon shops, and gunsmiths (e.g. Wilson, Arroyo, Coach Fred).")
    public let enableWeapons: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Vendor Availability")
    @runtimeProperty("ModSettings.category.order", "4")
    @runtimeProperty("ModSettings.displayName", "Ripperdocs")
    @runtimeProperty("ModSettings.description", "Cyberware clinics across NC & Dogtown (e.g. Viktor, Fingers, Cassius, Farida).")
    public let enableRipperdocs: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Vendor Availability")
    @runtimeProperty("ModSettings.category.order", "4")
    @runtimeProperty("ModSettings.displayName", "Netrunners & Trainers")
    @runtimeProperty("ModSettings.description", "Netrunner daemon specialists, tech stores, and trainers (e.g. Yoko, Nix, Pacifica).")
    public let enableNetrunners: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Vendor Availability")
    @runtimeProperty("ModSettings.category.order", "4")
    @runtimeProperty("ModSettings.displayName", "Junk Shops & Kiosks")
    @runtimeProperty("ModSettings.description", "Pawnbrokers, kiosks, and black market dealers (e.g. Michał Kiciński in Dogtown Stadium).")
    public let enableJunk: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Vendor Availability")
    @runtimeProperty("ModSettings.category.order", "4")
    @runtimeProperty("ModSettings.displayName", "Pharmacies / Medpoints")
    @runtimeProperty("ModSettings.description", "Neighborhood drugstores, med vendors, and medical clinics.")
    public let enableMedical: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Vendor Availability")
    @runtimeProperty("ModSettings.category.order", "4")
    @runtimeProperty("ModSettings.displayName", "Food & Bars")
    @runtimeProperty("ModSettings.description", "Diners, street noodles, and nightlife bars (e.g. Afterlife, El Coyote Cojo).")
    public let enableFood: Bool = true;

    @runtimeProperty("ModSettings.mod", "PAFS - Perks & Attributes for Sale")
    @runtimeProperty("ModSettings.category", "Vendor Availability")
    @runtimeProperty("ModSettings.category.order", "4")
    @runtimeProperty("ModSettings.displayName", "Clothing Stores")
    @runtimeProperty("ModSettings.description", "Apparel boutiques and thread shops (e.g. Jinguji, Stylishly).")
    public let enableClothing: Bool = true;

    public func GetPerkShardPrice() -> Int32 {
        if Equals(this.pricePreset, PAFSPricePreset.Casual) {
            return 3500;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Balanced) {
            return 20000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Expensive) {
            return 50000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Custom) {
            return this.perkShardPrice;
        }
        return 20000;
    }

    public func GetAttributeShardPrice() -> Int32 {
        if Equals(this.pricePreset, PAFSPricePreset.Casual) {
            return 5000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Balanced) {
            return 30000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Expensive) {
            return 65000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Custom) {
            return this.attributeShardPrice;
        }
        return 30000;
    }

    public func GetCWCapacityShardPrice() -> Int32 {
        if Equals(this.pricePreset, PAFSPricePreset.Casual) {
            return 4000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Balanced) {
            return 25000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Expensive) {
            return 55000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Custom) {
            return this.cwCapacityShardPrice;
        }
        return 25000;
    }

    public func GetHealthFoodPrice() -> Int32 {
        if Equals(this.pricePreset, PAFSPricePreset.Casual) {
            return 2500;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Balanced) {
            return 10000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Expensive) {
            return 30000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Custom) {
            return this.healthFoodPrice;
        }
        return 10000;
    }

    public func GetRAMShardPrice() -> Int32 {
        if Equals(this.pricePreset, PAFSPricePreset.Casual) {
            return 8000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Balanced) {
            return 35000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Expensive) {
            return 75000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Custom) {
            return this.ramShardPrice;
        }
        return 35000;
    }

    public func GetSkillShardXP() -> Int32 {
        if Equals(this.skillTier, PAFSSkillShardTier.Tier1) {
            return 500;
        }
        if Equals(this.skillTier, PAFSSkillShardTier.Tier2) {
            return 1000;
        }
        if Equals(this.skillTier, PAFSSkillShardTier.Tier3) {
            return 2000;
        }
        if Equals(this.skillTier, PAFSSkillShardTier.Tier4) {
            return 3500;
        }
        if Equals(this.skillTier, PAFSSkillShardTier.Tier5) {
            return 5000;
        }
        return 1000;
    }

    public func GetSkillShardPriceForTier(tier: PAFSSkillShardTier) -> Int32 {
        if Equals(this.pricePreset, PAFSPricePreset.Custom) {
            return this.skillShardPrice;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Casual) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return 1500; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return 3000; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return 5500; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return 8500; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return 12000; }
            return 3000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Balanced) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return 6000; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return 12000; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return 22000; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return 35000; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return 50000; }
            return 12000;
        }
        if Equals(this.pricePreset, PAFSPricePreset.Expensive) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return 15000; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return 28000; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return 45000; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return 60000; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return 75000; }
            return 28000;
        }
        return 12000;
    }

    public func GetSkillShardPrice() -> Int32 {
        return this.GetSkillShardPriceForTier(this.skillTier);
    }

    public func GetSkillShardPriceByTDB(tdbID: TweakDBID) -> Int32 {
        let tier: PAFSSkillShardTier = PAFSSettings.GetSkillShardTier(tdbID, this.skillTier);
        return this.GetSkillShardPriceForTier(tier);
    }

    public static func IsNetrunnerVendor(vendorID: TweakDBID, vendorType: gamedataVendorType) -> Bool {
        if vendorID == t"Vendors.wat_kab_netrunner_01" ||
           vendorID == t"Vendors.wat_lch_netrunner_01" ||
           vendorID == t"Vendors.wbr_jpn_netrunner_01" ||
           vendorID == t"Vendors.wbr_jpn_netrunner_02" ||
           vendorID == t"Vendors.hey_rey_netrunner_01" ||
           vendorID == t"Vendors.pac_cvi_techstore_01" ||
           vendorID == t"Vendors.NetrunnerTrainer" ||
           vendorID == t"Vendors.cz_stadium_netrunner_01" ||
           vendorID == t"Vendors.cz_con_netrunner_01" ||
           vendorID == t"Vendors.wat_kab_techstore_01" ||
           vendorID == t"Vendors.wbr_jpn_techstore_01" ||
           vendorID == t"Vendors.std_arr_techstore_01" ||
           vendorID == t"Vendors.std_rcr_techstore_01" {
            return true;
        }
        return false;
    }

    public static func IsMeleeTrainerVendor(vendorID: TweakDBID) -> Bool {
        if vendorID == t"Vendors.MeleeTrainer" ||
           vendorID == t"Vendors.wat_lch_melee_01" ||
           vendorID == t"Vendors.wat_lch_melee_02" ||
           vendorID == t"Vendors.wbr_jpn_melee_01" ||
           vendorID == t"Vendors.std_arr_melee_01" ||
           vendorID == t"Vendors.pac_cvi_melee_01" ||
           vendorID == t"Vendors.pac_wwd_melee_01" ||
           vendorID == t"Vendors.bls_ina_se5_melee_01" {
            return true;
        }
        return false;
    }

    public func IsVendorTypeEnabled(type: gamedataVendorType) -> Bool {
        if Equals(type, gamedataVendorType.Gunsmith) {
            return this.enableWeapons;
        }
        if Equals(type, gamedataVendorType.RipperDoc) {
            return this.enableRipperdocs;
        }
        if Equals(type, gamedataVendorType.SkillTrainer) || Equals(type, gamedataVendorType.Tech) || Equals(type, gamedataVendorType.Cyberware) {
            return this.enableNetrunners;
        }
        if Equals(type, gamedataVendorType.Junk) || Equals(type, gamedataVendorType.TechJunk) || Equals(type, gamedataVendorType.Kiosk) || Equals(type, gamedataVendorType.Market) {
            return this.enableJunk;
        }
        if Equals(type, gamedataVendorType.Medical) {
            return this.enableMedical;
        }
        if Equals(type, gamedataVendorType.Food) || Equals(type, gamedataVendorType.Drinks) || Equals(type, gamedataVendorType.GrilledFood) || Equals(type, gamedataVendorType.PackedFood) {
            return this.enableFood;
        }
        if Equals(type, gamedataVendorType.Clothing) || Equals(type, gamedataVendorType.Clothes) || Equals(type, gamedataVendorType.Armorsmith) {
            return this.enableClothing;
        }
        // Unmapped vendor types (DropPoint, VendingMachine, Glamdoc, Invalid) remain disabled
        return false;
    }

    public func IsVendorRecordEnabled(vendorID: TweakDBID, type: gamedataVendorType) -> Bool {
        // Dogtown Stadium Skill Shard Vendor (Michał Kiciński) is classified as Junkshop_HUB in TweakDB,
        // but acts as the primary skill shard / skillbook vendor in Phantom Liberty.
        // Enable him if either Netrunners & Trainers OR Junk Shops are enabled!
        if vendorID == t"Vendors.cz_stadium_junk_01_michal_k" {
            return this.enableNetrunners || this.enableJunk;
        }
        // Specific Netrunner & Tech shops belong to Netrunners & Trainers
        if PAFSSettings.IsNetrunnerVendor(vendorID, type) {
            return this.enableNetrunners;
        }
        // Melee weapon vendors & boxing trainers (Coach Fred) belong to Weapon Vendors
        if PAFSSettings.IsMeleeTrainerVendor(vendorID) {
            return this.enableWeapons;
        }
        return this.IsVendorTypeEnabled(type);
    }

    private func IsNeuralShardVendorAllowed(enabled: Bool, distribution: PAFSNeuralDistribution, vendorID: TweakDBID, vendorType: gamedataVendorType) -> Bool {
        if !enabled || !this.IsVendorRecordEnabled(vendorID, vendorType) {
            return false;
        }
        if Equals(distribution, PAFSNeuralDistribution.AllVendors) {
            return true;
        }
        // Exclude food/drink stalls, pharmacies, and clothing stores from stocking neural progression shards
        return !(Equals(vendorType, gamedataVendorType.Food) ||
                 Equals(vendorType, gamedataVendorType.Drinks) ||
                 Equals(vendorType, gamedataVendorType.GrilledFood) ||
                 Equals(vendorType, gamedataVendorType.PackedFood) ||
                 Equals(vendorType, gamedataVendorType.Medical) ||
                 Equals(vendorType, gamedataVendorType.Clothing) ||
                 Equals(vendorType, gamedataVendorType.Clothes) ||
                 Equals(vendorType, gamedataVendorType.Armorsmith));
    }

    public func IsPerkShardVendorAllowed(vendorID: TweakDBID, vendorType: gamedataVendorType) -> Bool {
        return this.IsNeuralShardVendorAllowed(this.enablePerkShards, this.perkDistribution, vendorID, vendorType);
    }

    public func IsAttributeShardVendorAllowed(vendorID: TweakDBID, vendorType: gamedataVendorType) -> Bool {
        return this.IsNeuralShardVendorAllowed(this.enableAttributeShards, this.attributeDistribution, vendorID, vendorType);
    }

    public func IsCWCapacityVendorAllowed(vendorID: TweakDBID, vendorType: gamedataVendorType, gi: GameInstance) -> Bool {
        if !this.enableCWCapacityShards {
            return false;
        }
        if this.enforceCWCap {
            let player: ref<PlayerPuppet> = GetPlayer(gi);
            if IsDefined(player) {
                let statsSys: ref<StatsSystem> = GameInstance.GetStatsSystem(gi);
                if IsDefined(statsSys) {
                    let capacity: Float = statsSys.GetStatValue(Cast<StatsObjectID>(player.GetEntityID()), gamedataStatType.Humanity);
                    if capacity >= PAFSSettings.GetCWCapacityCap() {
                        return false; // Hard cap reached: Stop selling Cyberware Capacity Shards!
                    }
                }
            }
        }
        let vendorEnabled: Bool = this.IsVendorRecordEnabled(vendorID, vendorType);
        if !vendorEnabled {
            return false;
        }
        if Equals(this.cwDistribution, PAFSCWDistribution.AllVendors) {
            return true;
        }
        if Equals(vendorType, gamedataVendorType.RipperDoc) || vendorID == t"Vendors.cz_stadium_junk_01_michal_k" {
            return true;
        }
        return false;
    }

    public func IsRAMShardVendorAllowed(vendorID: TweakDBID, vendorType: gamedataVendorType, gi: GameInstance) -> Bool {
        if !this.enableRAMShards {
            return false;
        }
        if this.enforceRAMCap {
            let player: ref<PlayerPuppet> = GetPlayer(gi);
            if IsDefined(player) {
                let statsSys: ref<StatsSystem> = GameInstance.GetStatsSystem(gi);
                if IsDefined(statsSys) {
                    let currentRAM: Float = statsSys.GetStatValue(Cast<StatsObjectID>(player.GetEntityID()), gamedataStatType.Memory);
                    if currentRAM >= Cast<Float>(this.ramCap) {
                        return false; // Hard cap reached: Stop selling RAM Shards!
                    }
                }
            }
        }
        let vendorEnabled: Bool = this.IsVendorRecordEnabled(vendorID, vendorType);
        if !vendorEnabled {
            return false;
        }
        if Equals(this.ramDistribution, PAFSRAMDistribution.AllVendors) {
            return true;
        }
        let isNet: Bool = ((PAFSSettings.IsNetrunnerVendor(vendorID, vendorType) || Equals(vendorType, gamedataVendorType.SkillTrainer)) && !PAFSSettings.IsMeleeTrainerVendor(vendorID)) || vendorID == t"Vendors.cz_stadium_junk_01_michal_k";
        if Equals(this.ramDistribution, PAFSRAMDistribution.RipperdocsAndNetrunners) {
            return isNet || Equals(vendorType, gamedataVendorType.RipperDoc);
        }
        // Default: Netrunners & Dogtown Stadium Only
        return isNet;
    }

    public func IsHealthFoodVendorAllowed(vendorID: TweakDBID, vendorType: gamedataVendorType, gi: GameInstance) -> Bool {
        if !this.enableHealthFood {
            return false;
        }

        let vendorEnabled: Bool = this.IsVendorRecordEnabled(vendorID, vendorType);
        if !vendorEnabled {
            return false;
        }

        if Equals(this.foodDistribution, PAFSFoodDistribution.AllVendors) {
            return true;
        }

        let isFoodVendor: Bool = Equals(vendorType, gamedataVendorType.Food) ||
                                 Equals(vendorType, gamedataVendorType.Drinks) ||
                                 Equals(vendorType, gamedataVendorType.GrilledFood) ||
                                 Equals(vendorType, gamedataVendorType.PackedFood);

        if Equals(this.foodDistribution, PAFSFoodDistribution.FoodVendorsOnly) {
            return isFoodVendor;
        }

        if Equals(this.foodDistribution, PAFSFoodDistribution.FoodAndMedical) {
            let isMedical: Bool = Equals(vendorType, gamedataVendorType.Medical);
            return isFoodVendor || isMedical;
        }

        return false;
    }

    public func IsSkillShardVendorAllowed(vendorID: TweakDBID, vendorType: gamedataVendorType, skillProf: gamedataProficiencyType, gi: GameInstance) -> Bool {
        if !this.enableSkillShards {
            return false;
        }

        // 1. Level 60 Cap Protection: If this proficiency is already maxed (>= 60), stop selling!
        let player: ref<PlayerPuppet> = GetPlayer(gi);
        if IsDefined(player) {
            let pds: ref<PlayerDevelopmentSystem> = GameInstance.GetScriptableSystemsContainer(gi).Get(n"PlayerDevelopmentSystem") as PlayerDevelopmentSystem;
            if IsDefined(pds) {
                let curLvl: Int32 = pds.GetProficiencyLevel(player, skillProf);
                if curLvl >= 60 {
                    return false;
                }
            }
        }

        // 2. Dogtown Stadium Black Market Dealer (Michał Kiciński) stocks all 5 if enabled!
        if vendorID == t"Vendors.cz_stadium_junk_01_michal_k" {
            return this.enableNetrunners || this.enableJunk;
        }

        // 3. General category enabled check
        if !this.IsVendorRecordEnabled(vendorID, vendorType) {
            return false;
        }

        // 4. Distribution check
        if Equals(this.skillDistribution, PAFSSkillDistribution.AllVendors) {
            return true;
        }

        let isRipper: Bool = Equals(vendorType, gamedataVendorType.RipperDoc);
        let isMelee: Bool = PAFSSettings.IsMeleeTrainerVendor(vendorID);
        let isNetrunner: Bool = (PAFSSettings.IsNetrunnerVendor(vendorID, vendorType) || Equals(vendorType, gamedataVendorType.SkillTrainer)) && !isMelee;
        let isGunsmith: Bool = Equals(vendorType, gamedataVendorType.Gunsmith);
        let isMedical: Bool = Equals(vendorType, gamedataVendorType.Medical);
        let isJunk: Bool = Equals(vendorType, gamedataVendorType.Junk) || Equals(vendorType, gamedataVendorType.TechJunk) || Equals(vendorType, gamedataVendorType.Market) || Equals(vendorType, gamedataVendorType.Kiosk);

        if Equals(this.skillDistribution, PAFSSkillDistribution.RipperdocsAndNetrunners) {
            return isRipper || isNetrunner;
        }

        if Equals(this.skillDistribution, PAFSSkillDistribution.Specialized) {
            // Solo: Gunsmiths (Shotguns/LMGs), Ripperdocs (Body chrome), Melee Trainers (Brawling), Pharmacies (Steroid stims)
            if Equals(skillProf, gamedataProficiencyType.StrengthSkill) {
                return isGunsmith || isRipper || isMelee || isMedical;
            }
            // Shinobi: Gunsmiths (Rifles/SMGs), Ripperdocs (Reflex/Sande chrome), Melee Trainers (Katanas/Blades)
            if Equals(skillProf, gamedataProficiencyType.ReflexesSkill) {
                return isGunsmith || isRipper || isMelee;
            }
            // Engineer: Gunsmiths (Tech weapons/Mods), Techstores / Netrunner shops, Junk/Scrap vendors
            if Equals(skillProf, gamedataProficiencyType.TechnicalAbilitySkill) {
                return isGunsmith || isNetrunner || isJunk;
            }
            // Netrunner: Netrunner shops and Techstores
            if Equals(skillProf, gamedataProficiencyType.IntelligenceSkill) {
                return isNetrunner;
            }
            // Headhunter: Gunsmiths (Pistols/Snipers), Ripperdocs (Stealth chrome), Melee Trainers (Throwing knives), Pharmacies (Focus stims)
            if Equals(skillProf, gamedataProficiencyType.CoolSkill) {
                return isGunsmith || isRipper || isMelee || isMedical;
            }
            return false;
        }

        return false;
    }

    public static func GetSkillShardTDB(prof: gamedataProficiencyType, tier: PAFSSkillShardTier) -> TweakDBID {
        if Equals(prof, gamedataProficiencyType.StrengthSkill) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return t"Items.PAFS_SoloShard_T1"; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return t"Items.PAFS_SoloShard_T2"; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return t"Items.PAFS_SoloShard_T3"; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return t"Items.PAFS_SoloShard_T4"; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return t"Items.PAFS_SoloShard_T5"; }
        }
        if Equals(prof, gamedataProficiencyType.ReflexesSkill) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return t"Items.PAFS_ShinobiShard_T1"; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return t"Items.PAFS_ShinobiShard_T2"; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return t"Items.PAFS_ShinobiShard_T3"; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return t"Items.PAFS_ShinobiShard_T4"; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return t"Items.PAFS_ShinobiShard_T5"; }
        }
        if Equals(prof, gamedataProficiencyType.TechnicalAbilitySkill) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return t"Items.PAFS_EngineerShard_T1"; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return t"Items.PAFS_EngineerShard_T2"; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return t"Items.PAFS_EngineerShard_T3"; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return t"Items.PAFS_EngineerShard_T4"; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return t"Items.PAFS_EngineerShard_T5"; }
        }
        if Equals(prof, gamedataProficiencyType.IntelligenceSkill) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return t"Items.PAFS_NetrunnerShard_T1"; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return t"Items.PAFS_NetrunnerShard_T2"; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return t"Items.PAFS_NetrunnerShard_T3"; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return t"Items.PAFS_NetrunnerShard_T4"; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return t"Items.PAFS_NetrunnerShard_T5"; }
        }
        if Equals(prof, gamedataProficiencyType.CoolSkill) {
            if Equals(tier, PAFSSkillShardTier.Tier1) { return t"Items.PAFS_HeadhunterShard_T1"; }
            if Equals(tier, PAFSSkillShardTier.Tier2) { return t"Items.PAFS_HeadhunterShard_T2"; }
            if Equals(tier, PAFSSkillShardTier.Tier3) { return t"Items.PAFS_HeadhunterShard_T3"; }
            if Equals(tier, PAFSSkillShardTier.Tier4) { return t"Items.PAFS_HeadhunterShard_T4"; }
            if Equals(tier, PAFSSkillShardTier.Tier5) { return t"Items.PAFS_HeadhunterShard_T5"; }
        }
        let fallbackID: TweakDBID;
        return fallbackID;
    }

    public func GetActiveSkillShardTDB(prof: gamedataProficiencyType) -> TweakDBID {
        let tdb: TweakDBID = PAFSSettings.GetSkillShardTDB(prof, this.skillTier);
        if TDBID.IsValid(tdb) {
            return tdb;
        }
        return PAFSSettings.GetSkillShardTDB(prof, PAFSSkillShardTier.Tier2);
    }

    public static func IsPAFSSkillShard(tdbID: TweakDBID) -> Bool {
        if tdbID == t"Items.PAFS_SoloShard" || tdbID == t"Items.PAFS_SoloShard_T1" || tdbID == t"Items.PAFS_SoloShard_T2" || tdbID == t"Items.PAFS_SoloShard_T3" || tdbID == t"Items.PAFS_SoloShard_T4" || tdbID == t"Items.PAFS_SoloShard_T5" {
            return true;
        }
        if tdbID == t"Items.PAFS_ShinobiShard" || tdbID == t"Items.PAFS_ShinobiShard_T1" || tdbID == t"Items.PAFS_ShinobiShard_T2" || tdbID == t"Items.PAFS_ShinobiShard_T3" || tdbID == t"Items.PAFS_ShinobiShard_T4" || tdbID == t"Items.PAFS_ShinobiShard_T5" {
            return true;
        }
        if tdbID == t"Items.PAFS_EngineerShard" || tdbID == t"Items.PAFS_EngineerShard_T1" || tdbID == t"Items.PAFS_EngineerShard_T2" || tdbID == t"Items.PAFS_EngineerShard_T3" || tdbID == t"Items.PAFS_EngineerShard_T4" || tdbID == t"Items.PAFS_EngineerShard_T5" {
            return true;
        }
        if tdbID == t"Items.PAFS_NetrunnerShard" || tdbID == t"Items.PAFS_NetrunnerShard_T1" || tdbID == t"Items.PAFS_NetrunnerShard_T2" || tdbID == t"Items.PAFS_NetrunnerShard_T3" || tdbID == t"Items.PAFS_NetrunnerShard_T4" || tdbID == t"Items.PAFS_NetrunnerShard_T5" {
            return true;
        }
        if tdbID == t"Items.PAFS_HeadhunterShard" || tdbID == t"Items.PAFS_HeadhunterShard_T1" || tdbID == t"Items.PAFS_HeadhunterShard_T2" || tdbID == t"Items.PAFS_HeadhunterShard_T3" || tdbID == t"Items.PAFS_HeadhunterShard_T4" || tdbID == t"Items.PAFS_HeadhunterShard_T5" {
            return true;
        }
        return false;
    }

    public static func GetSkillShardTier(tdbID: TweakDBID, fallbackTier: PAFSSkillShardTier) -> PAFSSkillShardTier {
        if tdbID == t"Items.PAFS_SoloShard_T1" || tdbID == t"Items.PAFS_ShinobiShard_T1" || tdbID == t"Items.PAFS_EngineerShard_T1" || tdbID == t"Items.PAFS_NetrunnerShard_T1" || tdbID == t"Items.PAFS_HeadhunterShard_T1" {
            return PAFSSkillShardTier.Tier1;
        }
        if tdbID == t"Items.PAFS_SoloShard_T2" || tdbID == t"Items.PAFS_ShinobiShard_T2" || tdbID == t"Items.PAFS_EngineerShard_T2" || tdbID == t"Items.PAFS_NetrunnerShard_T2" || tdbID == t"Items.PAFS_HeadhunterShard_T2" {
            return PAFSSkillShardTier.Tier2;
        }
        if tdbID == t"Items.PAFS_SoloShard_T3" || tdbID == t"Items.PAFS_ShinobiShard_T3" || tdbID == t"Items.PAFS_EngineerShard_T3" || tdbID == t"Items.PAFS_NetrunnerShard_T3" || tdbID == t"Items.PAFS_HeadhunterShard_T3" {
            return PAFSSkillShardTier.Tier3;
        }
        if tdbID == t"Items.PAFS_SoloShard_T4" || tdbID == t"Items.PAFS_ShinobiShard_T4" || tdbID == t"Items.PAFS_EngineerShard_T4" || tdbID == t"Items.PAFS_NetrunnerShard_T4" || tdbID == t"Items.PAFS_HeadhunterShard_T4" {
            return PAFSSkillShardTier.Tier4;
        }
        if tdbID == t"Items.PAFS_SoloShard_T5" || tdbID == t"Items.PAFS_ShinobiShard_T5" || tdbID == t"Items.PAFS_EngineerShard_T5" || tdbID == t"Items.PAFS_NetrunnerShard_T5" || tdbID == t"Items.PAFS_HeadhunterShard_T5" {
            return PAFSSkillShardTier.Tier5;
        }
        return fallbackTier;
    }

    public static func GetSkillShardData(tdbID: TweakDBID, out prof: gamedataProficiencyType, out skillName: String, out xp: Int32) -> Bool {
        // Solo
        if tdbID == t"Items.PAFS_SoloShard_T1" { prof = gamedataProficiencyType.StrengthSkill; skillName = "Solo"; xp = 500; return true; }
        if tdbID == t"Items.PAFS_SoloShard_T2" { prof = gamedataProficiencyType.StrengthSkill; skillName = "Solo"; xp = 1000; return true; }
        if tdbID == t"Items.PAFS_SoloShard_T3" { prof = gamedataProficiencyType.StrengthSkill; skillName = "Solo"; xp = 2000; return true; }
        if tdbID == t"Items.PAFS_SoloShard_T4" { prof = gamedataProficiencyType.StrengthSkill; skillName = "Solo"; xp = 3500; return true; }
        if tdbID == t"Items.PAFS_SoloShard_T5" { prof = gamedataProficiencyType.StrengthSkill; skillName = "Solo"; xp = 5000; return true; }
        if tdbID == t"Items.PAFS_SoloShard" { prof = gamedataProficiencyType.StrengthSkill; skillName = "Solo"; xp = 1000; return true; }

        // Shinobi
        if tdbID == t"Items.PAFS_ShinobiShard_T1" { prof = gamedataProficiencyType.ReflexesSkill; skillName = "Shinobi"; xp = 500; return true; }
        if tdbID == t"Items.PAFS_ShinobiShard_T2" { prof = gamedataProficiencyType.ReflexesSkill; skillName = "Shinobi"; xp = 1000; return true; }
        if tdbID == t"Items.PAFS_ShinobiShard_T3" { prof = gamedataProficiencyType.ReflexesSkill; skillName = "Shinobi"; xp = 2000; return true; }
        if tdbID == t"Items.PAFS_ShinobiShard_T4" { prof = gamedataProficiencyType.ReflexesSkill; skillName = "Shinobi"; xp = 3500; return true; }
        if tdbID == t"Items.PAFS_ShinobiShard_T5" { prof = gamedataProficiencyType.ReflexesSkill; skillName = "Shinobi"; xp = 5000; return true; }
        if tdbID == t"Items.PAFS_ShinobiShard" { prof = gamedataProficiencyType.ReflexesSkill; skillName = "Shinobi"; xp = 1000; return true; }

        // Engineer
        if tdbID == t"Items.PAFS_EngineerShard_T1" { prof = gamedataProficiencyType.TechnicalAbilitySkill; skillName = "Engineer"; xp = 500; return true; }
        if tdbID == t"Items.PAFS_EngineerShard_T2" { prof = gamedataProficiencyType.TechnicalAbilitySkill; skillName = "Engineer"; xp = 1000; return true; }
        if tdbID == t"Items.PAFS_EngineerShard_T3" { prof = gamedataProficiencyType.TechnicalAbilitySkill; skillName = "Engineer"; xp = 2000; return true; }
        if tdbID == t"Items.PAFS_EngineerShard_T4" { prof = gamedataProficiencyType.TechnicalAbilitySkill; skillName = "Engineer"; xp = 3500; return true; }
        if tdbID == t"Items.PAFS_EngineerShard_T5" { prof = gamedataProficiencyType.TechnicalAbilitySkill; skillName = "Engineer"; xp = 5000; return true; }
        if tdbID == t"Items.PAFS_EngineerShard" { prof = gamedataProficiencyType.TechnicalAbilitySkill; skillName = "Engineer"; xp = 1000; return true; }

        // Netrunner
        if tdbID == t"Items.PAFS_NetrunnerShard_T1" { prof = gamedataProficiencyType.IntelligenceSkill; skillName = "Netrunner"; xp = 500; return true; }
        if tdbID == t"Items.PAFS_NetrunnerShard_T2" { prof = gamedataProficiencyType.IntelligenceSkill; skillName = "Netrunner"; xp = 1000; return true; }
        if tdbID == t"Items.PAFS_NetrunnerShard_T3" { prof = gamedataProficiencyType.IntelligenceSkill; skillName = "Netrunner"; xp = 2000; return true; }
        if tdbID == t"Items.PAFS_NetrunnerShard_T4" { prof = gamedataProficiencyType.IntelligenceSkill; skillName = "Netrunner"; xp = 3500; return true; }
        if tdbID == t"Items.PAFS_NetrunnerShard_T5" { prof = gamedataProficiencyType.IntelligenceSkill; skillName = "Netrunner"; xp = 5000; return true; }
        if tdbID == t"Items.PAFS_NetrunnerShard" { prof = gamedataProficiencyType.IntelligenceSkill; skillName = "Netrunner"; xp = 1000; return true; }

        // Headhunter
        if tdbID == t"Items.PAFS_HeadhunterShard_T1" { prof = gamedataProficiencyType.CoolSkill; skillName = "Headhunter"; xp = 500; return true; }
        if tdbID == t"Items.PAFS_HeadhunterShard_T2" { prof = gamedataProficiencyType.CoolSkill; skillName = "Headhunter"; xp = 1000; return true; }
        if tdbID == t"Items.PAFS_HeadhunterShard_T3" { prof = gamedataProficiencyType.CoolSkill; skillName = "Headhunter"; xp = 2000; return true; }
        if tdbID == t"Items.PAFS_HeadhunterShard_T4" { prof = gamedataProficiencyType.CoolSkill; skillName = "Headhunter"; xp = 3500; return true; }
        if tdbID == t"Items.PAFS_HeadhunterShard_T5" { prof = gamedataProficiencyType.CoolSkill; skillName = "Headhunter"; xp = 5000; return true; }
        if tdbID == t"Items.PAFS_HeadhunterShard" { prof = gamedataProficiencyType.CoolSkill; skillName = "Headhunter"; xp = 1000; return true; }

        return false;
    }

    public static func GetCWCapacityCap() -> Float {
        let tdbCap: Float = TDB.GetFloat(t"BaseStats.Humanity.max");
        if tdbCap > 0.0 {
            return tdbCap;
        }
        return 450.0;
    }

    public static func ClampShardsToHeadroom(current: Float, cap: Float, bonusPerShard: Int32, maxQty: Int32) -> Int32 {
        if bonusPerShard <= 0 || current >= cap {
            return 1;
        }
        let needed: Int32 = CeilF((cap - current) / Cast<Float>(bonusPerShard));
        return Clamp(needed, 1, maxQty);
    }

    public static func Get(gi: GameInstance) -> ref<PAFSSettings> {
        return GameInstance.GetScriptableSystemsContainer(gi).Get(n"PAFSSettings") as PAFSSettings;
    }

    @if(ModuleExists("ModSettingsModule"))
    public func OnAttach() -> Void {
        ModSettings.RegisterListenerToClass(this);
    }

    @if(!ModuleExists("ModSettingsModule"))
    public func OnAttach() -> Void {}

    @if(ModuleExists("ModSettingsModule"))
    public func OnDetach() -> Void {
        ModSettings.UnregisterListenerToClass(this);
    }

    @if(!ModuleExists("ModSettingsModule"))
    public func OnDetach() -> Void {}
}

// -----------------------------------------------------------------
// Vendor Dynamic Stock & Stock Management
// -----------------------------------------------------------------
@addMethod(Vendor)
private func SyncPAFSItemStock(tdbID: TweakDBID, allowed: Bool, transSystem: ref<TransactionSystem>) -> Void {
    if !TDBID.IsValid(tdbID) {
        return;
    }

    let itemID: ItemID = ItemID.FromTDBID(tdbID);
    let foundIndex: Int32 = -1;
    let i: Int32 = 0;

    // Scan m_stock for tdbID: keep the first instance, eliminate any duplicate stacks
    while i < ArraySize(this.m_stock) {
        if ItemID.GetTDBID(this.m_stock[i].itemID) == tdbID {
            if allowed {
                if foundIndex < 0 {
                    foundIndex = i;
                    this.m_stock[i].quantity = 60;
                    this.m_stock[i].isAvailable = true;
                    i += 1;
                } else {
                    // Duplicate stack detected in m_stock; erase it
                    ArrayErase(this.m_stock, i);
                }
            } else {
                // Not allowed; erase all stacks of this item
                ArrayErase(this.m_stock, i);
            }
        } else {
            i += 1;
        }
    }

    if allowed {
        // If not present in m_stock at all, add a single stack of 60
        if foundIndex < 0 {
            let stack: SItemStack;
            stack.itemID = itemID;
            stack.quantity = 60;
            stack.isAvailable = true;
            ArrayPush(this.m_stock, stack);
            if !ArrayContains(this.m_newItems, tdbID) {
                ArrayPush(this.m_newItems, tdbID);
            }
        }

        // Sync with TransactionSystem: enforce hard clamp at exactly 60
        if IsDefined(transSystem) {
            let qty: Int32 = transSystem.GetItemQuantity(this.m_vendorObject, itemID);
            if qty > 60 {
                // Remove excess units if restock or duplicate stacks added extra items
                transSystem.RemoveItem(this.m_vendorObject, itemID, qty - 60);
            } else if qty < 5 {
                let record: ref<Item_Record> = TweakDBInterface.GetItemRecord(tdbID);
                if IsDefined(record) {
                    transSystem.GiveItem(this.m_vendorObject, itemID, 60 - qty, record.Tags());
                } else {
                    transSystem.GiveItem(this.m_vendorObject, itemID, 60 - qty);
                }
            }
        }
    } else if IsDefined(transSystem) {
        // If disabled or cap reached, purge all units from vendor's inventory
        let qty: Int32 = transSystem.GetItemQuantity(this.m_vendorObject, itemID);
        if qty > 0 {
            transSystem.RemoveItem(this.m_vendorObject, itemID, qty);
        }
    }
}

@addMethod(Vendor)
private func EnsurePAFSStock(settings: ref<PAFSSettings>) -> Void {
    if !IsDefined(this.m_vendorObject) {
        return;
    }

    let vendorType: gamedataVendorType = this.GetVendorType();
    if Equals(vendorType, gamedataVendorType.DropPoint) || Equals(vendorType, gamedataVendorType.VendingMachine) {
        return;
    }

    // Ensure baseline stock array is initialized before synchronizing
    this.LazyInitStock();

    let vendorID: TweakDBID = this.GetVendorTweakID();
    let vendorEnabled: Bool = settings.IsVendorRecordEnabled(vendorID, vendorType);

    let perkTDB: TweakDBID = t"Items.PAFS_PerkShard";
    let attrTDB: TweakDBID = t"Items.PAFS_AttributeShard";
    let foodTDB: TweakDBID = t"Items.PAFS_HealthFood";
    let cwTDB: TweakDBID = t"Items.PAFS_CyberwareCapacityShard";
    let ramTDB: TweakDBID = t"Items.PAFS_RAMShard";
    let soloTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.StrengthSkill);
    let shinoTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.ReflexesSkill);
    let engTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.TechnicalAbilitySkill);
    let netTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.IntelligenceSkill);
    let headTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.CoolSkill);

    let allowPerk: Bool = settings.IsPerkShardVendorAllowed(vendorID, vendorType);
    let allowAttr: Bool = settings.IsAttributeShardVendorAllowed(vendorID, vendorType);
    let allowFood: Bool = settings.IsHealthFoodVendorAllowed(vendorID, vendorType, this.m_gameInstance);
    let allowCW: Bool = settings.IsCWCapacityVendorAllowed(vendorID, vendorType, this.m_gameInstance);
    let allowRAM: Bool = settings.IsRAMShardVendorAllowed(vendorID, vendorType, this.m_gameInstance);
    let allowSolo: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.StrengthSkill, this.m_gameInstance);
    let allowShino: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.ReflexesSkill, this.m_gameInstance);
    let allowEng: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.TechnicalAbilitySkill, this.m_gameInstance);
    let allowNet: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.IntelligenceSkill, this.m_gameInstance);
    let allowHead: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.CoolSkill, this.m_gameInstance);

    let transSystem: ref<TransactionSystem> = GameInstance.GetTransactionSystem(this.m_gameInstance);

    // 1. Purge obsolete skill shard tiers and legacy clone items
    let i: Int32 = 0;
    let curTDB: TweakDBID;
    while i < ArraySize(this.m_stock) {
        curTDB = ItemID.GetTDBID(this.m_stock[i].itemID);
        if PAFSSettings.IsPAFSSkillShard(curTDB) {
            // Remove shards that don't match the active selected tier
            if curTDB != soloTDB && curTDB != shinoTDB && curTDB != engTDB && curTDB != netTDB && curTDB != headTDB {
                if IsDefined(transSystem) {
                    let inactiveQty: Int32 = transSystem.GetItemQuantity(this.m_vendorObject, this.m_stock[i].itemID);
                    if inactiveQty > 0 {
                        transSystem.RemoveItem(this.m_vendorObject, this.m_stock[i].itemID, inactiveQty);
                    }
                }
                ArrayErase(this.m_stock, i);
            } else {
                i += 1;
            }
        } else if curTDB == t"Items.Custom_Infinite_PerkShard" || curTDB == t"Items.Custom_Infinite_AttributeShard" || curTDB == t"Items.Custom_Infinite_HealthFood" {
            if IsDefined(transSystem) {
                let inactiveQty: Int32 = transSystem.GetItemQuantity(this.m_vendorObject, this.m_stock[i].itemID);
                if inactiveQty > 0 {
                    transSystem.RemoveItem(this.m_vendorObject, this.m_stock[i].itemID, inactiveQty);
                }
            }
            ArrayErase(this.m_stock, i);
        } else {
            i += 1;
        }
    }

    // 2. Synchronize all PAFS items to vendor stock and TransactionSystem
    this.SyncPAFSItemStock(perkTDB, allowPerk, transSystem);
    this.SyncPAFSItemStock(attrTDB, allowAttr, transSystem);
    this.SyncPAFSItemStock(foodTDB, allowFood, transSystem);
    this.SyncPAFSItemStock(cwTDB, allowCW, transSystem);
    this.SyncPAFSItemStock(ramTDB, allowRAM, transSystem);
    this.SyncPAFSItemStock(soloTDB, allowSolo, transSystem);
    this.SyncPAFSItemStock(shinoTDB, allowShino, transSystem);
    this.SyncPAFSItemStock(engTDB, allowEng, transSystem);
    this.SyncPAFSItemStock(netTDB, allowNet, transSystem);
    this.SyncPAFSItemStock(headTDB, allowHead, transSystem);
}

// -----------------------------------------------------------------
// Vendor Display Filter Hook
// -----------------------------------------------------------------
@wrapMethod(Vendor)
public func GetItemsForSale(checkPlayerCanBuy: Bool) -> array<SItemStack> {
    let vendorType: gamedataVendorType = this.GetVendorType();
    if Equals(vendorType, gamedataVendorType.DropPoint) || Equals(vendorType, gamedataVendorType.VendingMachine) {
        return wrappedMethod(checkPlayerCanBuy);
    }

    let settings: ref<PAFSSettings> = PAFSSettings.Get(this.m_gameInstance);
    if IsDefined(settings) {
        this.EnsurePAFSStock(settings);
    }

    let items: array<SItemStack> = wrappedMethod(checkPlayerCanBuy);

    if !IsDefined(settings) {
        return items;
    }

    let vendorID: TweakDBID = this.GetVendorTweakID();
    let vendorType: gamedataVendorType = this.GetVendorType();
    let vendorEnabled: Bool = settings.IsVendorRecordEnabled(vendorID, vendorType);
    let allowPerk: Bool = settings.IsPerkShardVendorAllowed(vendorID, vendorType);
    let allowAttr: Bool = settings.IsAttributeShardVendorAllowed(vendorID, vendorType);
    let allowFood: Bool = settings.IsHealthFoodVendorAllowed(vendorID, vendorType, this.m_gameInstance);
    let allowCW: Bool = settings.IsCWCapacityVendorAllowed(vendorID, vendorType, this.m_gameInstance);
    let allowRAM: Bool = settings.IsRAMShardVendorAllowed(vendorID, vendorType, this.m_gameInstance);
    let allowSolo: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.StrengthSkill, this.m_gameInstance);
    let allowShino: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.ReflexesSkill, this.m_gameInstance);
    let allowEng: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.TechnicalAbilitySkill, this.m_gameInstance);
    let allowNet: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.IntelligenceSkill, this.m_gameInstance);
    let allowHead: Bool = settings.IsSkillShardVendorAllowed(vendorID, vendorType, gamedataProficiencyType.CoolSkill, this.m_gameInstance);

    let filtered: array<SItemStack>;
    let perkTDB: TweakDBID = t"Items.PAFS_PerkShard";
    let attrTDB: TweakDBID = t"Items.PAFS_AttributeShard";
    let foodTDB: TweakDBID = t"Items.PAFS_HealthFood";
    let cwTDB: TweakDBID = t"Items.PAFS_CyberwareCapacityShard";
    let ramTDB: TweakDBID = t"Items.PAFS_RAMShard";
    let soloTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.StrengthSkill);
    let shinoTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.ReflexesSkill);
    let engTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.TechnicalAbilitySkill);
    let netTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.IntelligenceSkill);
    let headTDB: TweakDBID = settings.GetActiveSkillShardTDB(gamedataProficiencyType.CoolSkill);
    let itemTDB: TweakDBID;

    let addedPerk: Bool = false;
    let addedAttr: Bool = false;
    let addedFood: Bool = false;
    let addedCW: Bool = false;
    let addedRAM: Bool = false;
    let addedSolo: Bool = false;
    let addedShino: Bool = false;
    let addedEng: Bool = false;
    let addedNet: Bool = false;
    let addedHead: Bool = false;

    for stack in items {
        itemTDB = ItemID.GetTDBID(stack.itemID);
        if itemTDB == perkTDB {
            if allowPerk && !addedPerk { ArrayPush(filtered, stack); addedPerk = true; }
        } else if itemTDB == attrTDB {
            if allowAttr && !addedAttr { ArrayPush(filtered, stack); addedAttr = true; }
        } else if itemTDB == foodTDB {
            if allowFood && !addedFood { ArrayPush(filtered, stack); addedFood = true; }
        } else if itemTDB == cwTDB {
            if allowCW && !addedCW { ArrayPush(filtered, stack); addedCW = true; }
        } else if itemTDB == ramTDB {
            if allowRAM && !addedRAM { ArrayPush(filtered, stack); addedRAM = true; }
        } else if itemTDB == soloTDB {
            if allowSolo && !addedSolo { ArrayPush(filtered, stack); addedSolo = true; }
        } else if itemTDB == shinoTDB {
            if allowShino && !addedShino { ArrayPush(filtered, stack); addedShino = true; }
        } else if itemTDB == engTDB {
            if allowEng && !addedEng { ArrayPush(filtered, stack); addedEng = true; }
        } else if itemTDB == netTDB {
            if allowNet && !addedNet { ArrayPush(filtered, stack); addedNet = true; }
        } else if itemTDB == headTDB {
            if allowHead && !addedHead { ArrayPush(filtered, stack); addedHead = true; }
        } else if PAFSSettings.IsPAFSSkillShard(itemTDB) {
            // Drop inactive / obsolete tier shards
        } else if itemTDB == t"Items.Custom_Infinite_PerkShard" || itemTDB == t"Items.Custom_Infinite_AttributeShard" || itemTDB == t"Items.Custom_Infinite_HealthFood" {
            // Drop obsolete clone items
        } else {
            ArrayPush(filtered, stack);
        }
    }

    return filtered;
}

// -----------------------------------------------------------------
// Price Hook
// -----------------------------------------------------------------
@wrapMethod(MarketSystem)
public static func GetBuyPrice(vendorObject: wref<GameObject>, itemID: ItemID) -> Int32 {
    if IsDefined(vendorObject) {
        let tdbID: TweakDBID = ItemID.GetTDBID(itemID);
        let settings: ref<PAFSSettings> = PAFSSettings.Get(vendorObject.GetGame());
        if IsDefined(settings) {
            if tdbID == t"Items.PAFS_PerkShard" {
                return settings.GetPerkShardPrice();
            }
            if tdbID == t"Items.PAFS_AttributeShard" {
                return settings.GetAttributeShardPrice();
            }
            if tdbID == t"Items.PAFS_CyberwareCapacityShard" {
                return settings.GetCWCapacityShardPrice();
            }
            if tdbID == t"Items.PAFS_RAMShard" {
                return settings.GetRAMShardPrice();
            }
            if tdbID == t"Items.PAFS_HealthFood" {
                return settings.GetHealthFoodPrice();
            }
            if PAFSSettings.IsPAFSSkillShard(tdbID) {
                return settings.GetSkillShardPriceByTDB(tdbID);
            }
        }
    }

    return wrappedMethod(vendorObject, itemID);
}

// -----------------------------------------------------------------
// Multi-Consumption Hook (On Item Pickup / Vendor Purchase)
// -----------------------------------------------------------------
@wrapMethod(PlayerPuppet)
protected cb func OnItemAddedToInventory(evt: ref<ItemAddedEvent>) -> Bool {
    let tdbID: TweakDBID = ItemID.GetTDBID(evt.itemID);

    // 1. Cyberware Capacity Shard Multi-Consumption
    // Handled BEFORE wrappedMethod to prevent vanilla's hardcoded +6 world-drop effector from firing on the first item!
    if tdbID == t"Items.PAFS_CyberwareCapacityShard" {
        let transSystem: ref<TransactionSystem> = GameInstance.GetTransactionSystem(this.GetGame());
        let count: Int32 = transSystem.GetItemQuantity(this, evt.itemID);
        if count > 0 {
            transSystem.RemoveItem(this, evt.itemID, count);

            let settings: ref<PAFSSettings> = PAFSSettings.Get(this.GetGame());
            let bonusPerShard: Float = 5.0;
            let enforceCap: Bool = true;
            if IsDefined(settings) {
                bonusPerShard = Cast<Float>(settings.cwCapacityBonus);
                enforceCap = settings.enforceCWCap;
            }
            let cwCap: Float = PAFSSettings.GetCWCapacityCap();

            let statsSystem: ref<StatsSystem> = GameInstance.GetStatsSystem(this.GetGame());
            let currentCap: Float = 0.0;
            if IsDefined(statsSystem) {
                currentCap = statsSystem.GetStatValue(Cast<StatsObjectID>(this.GetEntityID()), gamedataStatType.Humanity);
            }

            if bonusPerShard > 0.0 && (!enforceCap || currentCap < cwCap) {
                let totalBonus: Float = bonusPerShard * Cast<Float>(count);
                if enforceCap && (currentCap + totalBonus) > cwCap {
                    totalBonus = cwCap - currentCap;
                }

                let modifier: ref<gameConstantStatModifierData> = new gameConstantStatModifierData();
                modifier.modifierType = gameStatModifierType.Additive;
                modifier.statType = gamedataStatType.Humanity;
                modifier.value = totalBonus;
                statsSystem.AddSavedModifier(Cast<StatsObjectID>(this.GetEntityID()), modifier);

                let bonusInt: Int32 = Cast<Int32>(totalBonus);
                let shardName: String = GetLocalizedTextByKey(TweakDBInterface.GetItemRecord(tdbID).DisplayName());
                if StrLen(shardName) == 0 {
                    shardName = "Cyberware Capacity Shard";
                }
                let notification_Message: String = shardName + "\n+" + ToString(bonusInt) + " Cyberware Capacity";
                if enforceCap && (currentCap + totalBonus) >= cwCap {
                    notification_Message = notification_Message + " (Max " + ToString(Cast<Int32>(cwCap)) + " Reached)";
                }
                this.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
            } else if enforceCap && currentCap >= cwCap {
                let shardName: String = GetLocalizedTextByKey(TweakDBInterface.GetItemRecord(tdbID).DisplayName());
                if StrLen(shardName) == 0 {
                    shardName = "Cyberware Capacity Shard";
                }
                let notification_Message: String = shardName + "\nMaximum Cyberware Capacity (" + ToString(Cast<Int32>(cwCap)) + ") Reached";
                this.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
            }
        }
        return true;
    }

    // 2. Cyberware RAM Shard Multi-Consumption
    if tdbID == t"Items.PAFS_RAMShard" {
        let transSystem: ref<TransactionSystem> = GameInstance.GetTransactionSystem(this.GetGame());
        let count: Int32 = transSystem.GetItemQuantity(this, evt.itemID);
        if count > 0 {
            transSystem.RemoveItem(this, evt.itemID, count);

            let settings: ref<PAFSSettings> = PAFSSettings.Get(this.GetGame());
            let bonusPerShard: Float = 1.0;
            let maxCap: Float = 50.0;
            let enforceCap: Bool = true;
            if IsDefined(settings) {
                bonusPerShard = Cast<Float>(settings.ramBonus);
                maxCap = Cast<Float>(settings.ramCap);
                enforceCap = settings.enforceRAMCap;
            }

            let statsSystem: ref<StatsSystem> = GameInstance.GetStatsSystem(this.GetGame());
            let currentRAM: Float = 0.0;
            if IsDefined(statsSystem) {
                currentRAM = statsSystem.GetStatValue(Cast<StatsObjectID>(this.GetEntityID()), gamedataStatType.Memory);
            }

            if bonusPerShard > 0.0 && (!enforceCap || currentRAM < maxCap) {
                let totalBonus: Float = bonusPerShard * Cast<Float>(count);
                if enforceCap && (currentRAM + totalBonus) > maxCap {
                    totalBonus = maxCap - currentRAM;
                }

                let modifier: ref<gameConstantStatModifierData> = new gameConstantStatModifierData();
                modifier.modifierType = gameStatModifierType.Additive;
                modifier.statType = gamedataStatType.Memory;
                modifier.value = totalBonus;
                statsSystem.AddSavedModifier(Cast<StatsObjectID>(this.GetEntityID()), modifier);

                let bonusInt: Int32 = Cast<Int32>(totalBonus);
                let shardName: String = GetLocalizedTextByKey(TweakDBInterface.GetItemRecord(tdbID).DisplayName());
                if StrLen(shardName) == 0 {
                    shardName = "RAM Upgrade";
                }
                let notification_Message: String = shardName + "\n+" + ToString(bonusInt) + " Max RAM";
                if enforceCap && (currentRAM + totalBonus) >= maxCap {
                    notification_Message = notification_Message + " (Max " + ToString(Cast<Int32>(maxCap)) + " Reached)";
                }
                this.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
            } else if enforceCap && currentRAM >= maxCap {
                let shardName: String = GetLocalizedTextByKey(TweakDBInterface.GetItemRecord(tdbID).DisplayName());
                if StrLen(shardName) == 0 {
                    shardName = "RAM Upgrade";
                }
                let notification_Message: String = shardName + "\nMaximum RAM (" + ToString(Cast<Int32>(maxCap)) + ") Reached";
                this.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
            }
        }
        return true;
    }

    // 3. Permanent Health Food Multi-Consumption
    if tdbID == t"Items.PAFS_HealthFood" {
        let transSystem: ref<TransactionSystem> = GameInstance.GetTransactionSystem(this.GetGame());
        let count: Int32 = transSystem.GetItemQuantity(this, evt.itemID);
        if count > 0 {
            transSystem.RemoveItem(this, evt.itemID, count);

            let totalBonus: Float = 7.0 * Cast<Float>(count);
            let modifier: ref<gameConstantStatModifierData> = new gameConstantStatModifierData();
            modifier.modifierType = gameStatModifierType.Additive;
            modifier.statType = gamedataStatType.Health;
            modifier.value = totalBonus;
            GameInstance.GetStatsSystem(this.GetGame()).AddSavedModifier(Cast<StatsObjectID>(this.GetEntityID()), modifier);

            let foodName: String = GetLocalizedTextByKey(TweakDBInterface.GetItemRecord(tdbID).DisplayName());
            if StrLen(foodName) == 0 {
                foodName = GetLocalizedText("LocKey#93104");
            }
            let bonusInt: Int32 = Cast<Int32>(totalBonus);
            let notification_Message: String = foodName + "\n+" + ToString(bonusInt) + " Max Health";
            this.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
        }
        return true;
    }

    // 3. Skill Progression Shards Multi-Consumption
    if PAFSSettings.IsPAFSSkillShard(tdbID) {
        let transSystem: ref<TransactionSystem> = GameInstance.GetTransactionSystem(this.GetGame());
        let count: Int32 = transSystem.GetItemQuantity(this, evt.itemID);
        if count > 0 {
            transSystem.RemoveItem(this, evt.itemID, count);

            let profType: gamedataProficiencyType = gamedataProficiencyType.StrengthSkill;
            let skillName: String = "Solo";
            let xpPerShard: Int32 = 1000;

            if !PAFSSettings.GetSkillShardData(tdbID, profType, skillName, xpPerShard) {
                let settings: ref<PAFSSettings> = PAFSSettings.Get(this.GetGame());
                if IsDefined(settings) {
                    xpPerShard = settings.GetSkillShardXP();
                }
            }

            let pds: ref<PlayerDevelopmentSystem> = GameInstance.GetScriptableSystemsContainer(this.GetGame()).Get(n"PlayerDevelopmentSystem") as PlayerDevelopmentSystem;
            let curLvl: Int32 = 0;
            if IsDefined(pds) {
                curLvl = pds.GetProficiencyLevel(this, profType);
            }

            let shardTitle: String = GetLocalizedTextByKey(TweakDBInterface.GetItemRecord(tdbID).DisplayName());
            if StrLen(shardTitle) == 0 {
                shardTitle = "Skill Progression Shard: " + skillName;
            }

            if curLvl >= 60 {
                let notification_Message: String = shardTitle + "\nMaximum Level (60) Reached";
                this.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
            } else {
                let totalXP: Int32 = xpPerShard * count;
                if IsDefined(pds) {
                    let request: ref<AddExperience> = new AddExperience();
                    request.Set(this, totalXP, profType, false);
                    pds.QueueRequest(request);
                }

                let notification_Message: String = shardTitle + "\n+" + ToString(totalXP) + " XP";
                this.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
            }
        }
        return true;
    }

    let result: Bool = wrappedMethod(evt);

    // 4. Perk & Attribute Multi-Consumption
    let itemRecord: ref<Item_Record> = TweakDBInterface.GetItemRecord(tdbID);
    if IsDefined(itemRecord) && Equals(itemRecord.ItemType().Type(), gamedataItemType.Con_Skillbook) {
        let transSystem: ref<TransactionSystem> = GameInstance.GetTransactionSystem(this.GetGame());
        let remaining: Int32 = transSystem.GetItemQuantity(this, evt.itemID);
        
        while remaining > 0 {
            ItemActionsHelper.LearnItem(this, evt.itemID, true);
            let newRemaining: Int32 = transSystem.GetItemQuantity(this, evt.itemID);
            if newRemaining >= remaining {
                break; // Safeguard against infinite loops
            }
            remaining = newRemaining;
        }
    }

    return result;
}

// -----------------------------------------------------------------
// Manual Consumption Hook (Backpack Item Action)
// -----------------------------------------------------------------
@wrapMethod(ConsumeAction)
public func CompleteAction(gameInstance: GameInstance) -> Void {
    wrappedMethod(gameInstance);

    let tdbID: TweakDBID = ItemID.GetTDBID(this.GetItemData().GetID());
    if tdbID == t"Items.PAFS_HealthFood" {
        let player: ref<PlayerPuppet> = GetPlayer(gameInstance);
        if IsDefined(player) {
            let modifier: ref<gameConstantStatModifierData> = new gameConstantStatModifierData();
            modifier.modifierType = gameStatModifierType.Additive;
            modifier.statType = gamedataStatType.Health;
            modifier.value = 7.0;
            GameInstance.GetStatsSystem(gameInstance).AddSavedModifier(Cast<StatsObjectID>(player.GetEntityID()), modifier);

            let foodName: String = GetLocalizedTextByKey(TweakDBInterface.GetItemRecord(tdbID).DisplayName());
            if StrLen(foodName) == 0 {
                foodName = GetLocalizedText("LocKey#93104");
            }
            let notification_Message: String = foodName + "\n+7 Max Health";
            player.SetWarningMessage(notification_Message, SimpleMessageType.Neutral);
        }
    }
}

// -----------------------------------------------------------------
// Vendor Quantity Picker Hard-Cap Clamp
// -----------------------------------------------------------------
@wrapMethod(FullscreenVendorGameController)
private func GetMaxQuantity(item: wref<UIInventoryItem>, opt isPlayerItem: Bool, opt isBuybackStack: Bool) -> Int32 {
    let maxQty: Int32 = wrappedMethod(item, isPlayerItem, isBuybackStack);
    if isPlayerItem || isBuybackStack || maxQty <= 1 {
        return maxQty;
    }
    if !IsDefined(this.m_vendorUserData) || IsDefined(this.m_storageUserData) {
        return maxQty;
    }
    if !IsDefined(item) || !IsDefined(this.m_player) {
        return maxQty;
    }

    let gi: GameInstance = this.m_player.GetGame();
    let settings: ref<PAFSSettings> = PAFSSettings.Get(gi);
    if !IsDefined(settings) {
        return maxQty;
    }

    let tdbID: TweakDBID = item.GetTweakDBID();
    let playerID: StatsObjectID = Cast<StatsObjectID>(this.m_player.GetEntityID());

    if tdbID == t"Items.PAFS_CyberwareCapacityShard" {
        if !settings.enforceCWCap {
            return maxQty;
        }
        let statsSystem: ref<StatsSystem> = GameInstance.GetStatsSystem(gi);
        if IsDefined(statsSystem) {
            let currentCap: Float = statsSystem.GetStatValue(playerID, gamedataStatType.Humanity);
            return PAFSSettings.ClampShardsToHeadroom(currentCap, PAFSSettings.GetCWCapacityCap(), settings.cwCapacityBonus, maxQty);
        }
        return maxQty;
    }

    if tdbID == t"Items.PAFS_RAMShard" {
        if !settings.enforceRAMCap {
            return maxQty;
        }
        let statsSystem: ref<StatsSystem> = GameInstance.GetStatsSystem(gi);
        if IsDefined(statsSystem) {
            let currentRAM: Float = statsSystem.GetStatValue(playerID, gamedataStatType.Memory);
            return PAFSSettings.ClampShardsToHeadroom(currentRAM, Cast<Float>(settings.ramCap), settings.ramBonus, maxQty);
        }
        return maxQty;
    }

    if PAFSSettings.IsPAFSSkillShard(tdbID) {
        let profType: gamedataProficiencyType = gamedataProficiencyType.StrengthSkill;
        let skillName: String = "";
        let xpPerShard: Int32 = 1000;
        if !PAFSSettings.GetSkillShardData(tdbID, profType, skillName, xpPerShard) || xpPerShard <= 0 {
            xpPerShard = settings.GetSkillShardXP();
        }
        if xpPerShard <= 0 {
            return maxQty;
        }

        let pds: ref<PlayerDevelopmentSystem> = GameInstance.GetScriptableSystemsContainer(gi).Get(n"PlayerDevelopmentSystem") as PlayerDevelopmentSystem;
        if !IsDefined(pds) {
            return maxQty;
        }

        let curLvl: Int32 = pds.GetProficiencyLevel(this.m_player, profType);
        if curLvl >= 60 {
            return 1;
        }

        let totalXP: Int32 = pds.GetRemainingExpForLevelUp(this.m_player, profType);
        if totalXP <= 0 {
            return 1;
        }

        let maxNeededXP: Int32 = maxQty * xpPerShard;
        if curLvl < 59 && totalXP < maxNeededXP {
            let profRecord: wref<Proficiency_Record> = RPGManager.GetProficiencyRecord(profType);
            let statsDataSys: ref<StatsDataSystem> = GameInstance.GetStatsDataSystem(gi);
            if !IsDefined(profRecord) || !IsDefined(statsDataSys) {
                return maxQty;
            }
            let curveSet: CName = profRecord.CurveSetName();
            let colName: CName = profRecord.CurveName();
            if Equals(curveSet, n"") || Equals(colName, n"") {
                return maxQty;
            }
            let nextLvl: Int32 = curLvl + 2;
            while nextLvl <= 60 && totalXP < maxNeededXP {
                let stepXP: Int32 = Cast<Int32>(statsDataSys.GetValueFromCurve(curveSet, Cast<Float>(nextLvl), colName));
                if stepXP <= 0 {
                    return maxQty;
                }
                totalXP += stepXP;
                nextLvl += 1;
            }
        }

        let needed: Int32 = CeilF(Cast<Float>(totalXP) / Cast<Float>(xpPerShard));
        return Clamp(needed, 1, maxQty);
    }

    return maxQty;
}

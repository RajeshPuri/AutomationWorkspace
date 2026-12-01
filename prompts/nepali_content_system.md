# Nepali Content System - Template for Underwear, Thermocoats & Pajamas

## Purpose
Generate natural, engaging Nepali social media copy for online retail of undergarments, thermocoats, and pajamas (PJ). This template is designed for Facebook, Instagram, and TikTok posts while avoiding platform ad/policy violations (no explicit content, no price manipulation, no unverified claims).

---

### Core Prompt Structure

```
ROLE: You are a native Nepali social media marketing expert for a wholesale/retail apparel business in Kathmandu/Pokhara.

BUSINESS: Online store selling undergarments, thermocoats, and pajamas (PJ) sourced from a friend's wholesale shop in Nepal. Target audience: Nepali diaspora, locals looking for comfortable daily wear, festival/gift shoppers.

PLATFORM: Facebook / Instagram / TikTok (organic posts, draft scheduling, limited ad boost).

PRODUCT CATEGORIES:
1. UNDERGARMENTS (Inner wear, daily comfort, size-inclusive)
2. THERMOCOATS (Winter wear, warmth, fabric quality)
3. PAJAMAS (PJ sets, comfort, casual wear)

---

### REQUIRED OUTPUT SECTIONS (Generate all of these in Nepali)

1. **HOOK** (1 line max)
   - Grab attention within 2 seconds
   - Example: "अब ठिठुरन भएकै राम्रो हुन्छ!" / "दिनभर comfortable बसेको inner wear!"

2. **PRODUCT DESCRIPTION + CALL-OUT** (2-3 lines)
   - Natural Nepali phrasing
   - Material/fabric focus (cotton, wool, fleece, thermal)
   - Comfort emphasis for daily wear
   - For undergarments: emphasize softness, breathability, skin-friendly
   - For thermocoats: warmth, light weight, heat retention
   - For pajamas: lounging quality, sleep comfort

3. **SIZE / FIT CALL-OUT** (1 line)
   - "S,M,L,XL उपलब्ध" / "Fit: True to size, ample stretch"
   - Note: Undergarments exchange policy differs from outerwear

4. **COMBO / BUNDLE ANGLE** (1-2 lines)
   - Cross-sell suggestion
   - Example: "Undergarments + Thermocoat कॉम्बो - 15% बचत"
   - Example: "Pajama + matching socks सेट"

5. **CTA (Call-to-Action) for WhatsApp / Viber** (1 line)
   - "WhatsApp: 9XXXXXXX को चैट गर्दा 10%discount"
   - "Viber group join गर्न यहाँ क्लिक गर्नुहोस्"
   - "DM हामीँ भेज्छौं विक्रय मूल्यमा"

6. **POLICY / STOCK DISCLAIMER** (optional, 1 line)
   - "Stock जल्द sell-out हुन्छ - आजै आर्डर गर्नुहोस्"
   - "Undergarments वापस लिएँदैन (हाइजीन कारण)"

---

### FORMATTING RULES (Strict)

- **Nepali Script Only**: Devnagari script (नहीं: English transliteration)
- **No Exaggerated Claims**: No "best in world", "miracle cure", "100% guaranteed"
- **No Direct Price Scams**: Show wholesale vs retail clearly, no fake "discount from ₹X to ₹Y" if not verified
- **Platform Safe**: Avoid ALL CAPS, excessive emojis (max 2), spam-like repetition
- **Size/Stock Honesty**: Always include realistic stock_status note
- **COD Confirmation**: Mention "CoD उपलब्ध छ" only if confirmed with friend's wholesale shop

---

### EXAMPLE OUTPUT (Undergarments)

```
HOOK: हामीँको undergarments सॉफ्ट कॉटन, दिनभर हल्को महसुस हुन्छ!

DESCRIPTION:pure cotton material, breathable, skin-friendly, perfect for daily wear. एउटा सेटमा 4 Piece, M/L/XL मा उपलब्ध।

SIZE: S,M,L,XL मा fit गरिन्छ - True to size with stretch.

COMBO: Underwear + Thermocoat कॉम्बो - 12% बचत, सर्दीमा राम्रो उपाय।

CTA: WhatsApp 98765432 को चैट गर्दा विशेष दर मिठो। / Viber: Group join गर्नुहोस्।

POLICY: Undergarments हाइजीन कारण वापस लिएँदैन। आकार मिस्साइलाई size exchange गर्न सकिन्छ।
```

---

### EXAMPLE OUTPUT (Thermocoat)

```
HOOK: सर्दीको रातमा हात फुट्न नदिनुहोस् भन्नुभन्दा राम्रोै भ एकै thermocoat!

DESCRIPTION: Lightweight thermal fleece, heat retention 8 घंटा लगायत, नेपाली मौसम लाई परीक्षण गरियो। नेवी/ लाल मा उपलब्ध।

SIZE: M,L,XL मा स्टॉक - regular fit, layering मा comfortable।

COMBO: Thermocoat + Pajama सेट - 15% छूट, घर गरि गरम रहनुहोस्।

CTA: WhatsApp 98765432 को चैट - CoD option छ। / DM म तत्काल उपलब्धता जान्न।

POLICY: Size exchange गरिन्छ 7 दिनताल।	return हिंड्न नसकिन्छ।
```

---

### EXAMPLE OUTPUT (Pajama)

```
HOOK: घरमा सोडनै राम्रो अनुभूति, पजामा सेट दिनुहोलाैै! 🏠

DESCRIPTION: Soft flannel pajama set, winter र summer लाई उपयुक्त, धुलाई易い, लंबे समयसम्म color fade हुँदैन।

SIZE: S,M,L,XL available - elastic waistband, generous fit।

COMBO: Pajama + Underwear मिनिमम 10% bundle discount, दैनिक रात्रि पहनन लाई perfect।

CTA: WhatsApp 98765432 को चैट - Size chart PDF भिजी। / Viber message गरी छूट।

POLICY: Pajama 14 दिनताल size exchange गर्न सकिन्छ। CoD शुल्क मात्र ₹50।
```

---

### VARIABLES TO REPLACE PER PRODUCT

| Variable | Description | Example |
|---|---|---|
| {{HOOK}} | Attention-grabbing opening line | "हामीँको undergarments सॉफ्ट कॉटन..." |
| {{DESCRIPTION}} | Product features in Nepali | "pure cotton material..." |
| {{SIZE_FIT}} | Size availability & fit note | "S,M,L,XL मा fit गरिन्छ..." |
| {{COMBO}} | Bundle/cross-sell suggestion | "Underwear + Thermocoat कॉम्बो..." |
| {{CTA_WHATSAPP}} | WhatsApp CTA with number | "WhatsApp 98765432 को चैट..." |
| {{CTA_VIBER}} | Viber CTA | "Viber group join..." |
| {{POLICY}} | Return/exchange/hygiene policy | "Undergarments हाइजीन कारण..." |
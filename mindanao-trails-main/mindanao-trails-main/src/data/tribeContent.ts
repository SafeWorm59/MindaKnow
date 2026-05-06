// Rich cultural content for each tribe, keyed by tribe id (matches src/data/tribes.ts).
// Use em-dash ("—") inside greeting cells when data is not yet documented.

export interface GreetingRow {
  english: string;
  tagalog: string;
  native: string; // "—" if unknown
}

export interface CuisineItem {
  name: string;
  description: string;
  type?: string; // Meal / Dessert / Snack / Condiment / Side Dish ...
  method?: string; // Saute / Steaming / Deep frying ...
}

export interface LiteratureItem {
  name: string;
  description: string;
  type?: string;
}

export interface MusicItem {
  name: string;
  description: string;
  function?: string;
}

export interface TextileItem {
  name: string;
  description: string;
  category: "textile" | "attire";
}

export interface DanceItem {
  name: string;
  description: string;
  function?: string;
  music?: string;
}

export interface VisualArtItem {
  name: string;
  description: string;
  artForm?: string;
}

export interface TribeContent {
  // General info
  population?: string;
  location?: string;
  overview?: string;
  // Language
  languageName?: string;
  languageFamily?: string;
  dialects?: string;
  writingSystem?: string;
  mutualIntelligibility?: string;
  // Lists
  greetings: GreetingRow[];
  cuisine: CuisineItem[];
  literature: LiteratureItem[];
  music: MusicItem[];
  textiles: TextileItem[]; // includes attire (category)
  dances: DanceItem[];
  visualArts: VisualArtItem[];
}

const D = "—";

const baseGreetings = (rows: Array<[string, string, string?]>): GreetingRow[] =>
  rows.map(([english, tagalog, native]) => ({ english, tagalog, native: native ?? D }));

// ---------------- MARANAO ----------------
const maranao: TribeContent = {
  population: "1.8 million (2020)",
  location: "Lanao del Sur & Lanao del Norte (Lake Lanao region)",
  overview:
    "The Maranao are a Moro ethnolinguistic group native to the area surrounding Lake Lanao in Mindanao. They are known for their rich cultural heritage, particularly the Darangen epic, intricate okir art designs, and the kulintang musical tradition. Their society is deeply influenced by Islam, which shapes their customs, traditions, and way of life.",
  languageName: "Maranao / Meranaw",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Danao",
  dialects: "None",
  writingSystem: "Kirim Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Maguindanaon, Iranun",
  greetings: baseGreetings([
    ["Hello", "Hello", "Salam / Assalaamu Alaykum"],
    ["Good morning", "Magandang umaga", "Mapiya a kapipita"],
    ["Good noon", "Magandang tanghali", D],
    ["Good afternoon", "Magandang hapon", "Mapiya a kagabi"],
    ["Good evening", "Magandang gabi", "Mapiya a kagagawie"],
    ["How are you?", "Kamusta ka?", "Mapipiya ka?"],
    ["I'm fine", "Mabuti naman", "Mapipiya ako bo"],
    ["Thank you", "Salamat", "Salamat / Shukran"],
    ["Long time no see", "Matagal na tayong di nagkita", "Miyathey a da tano den makapagilaya"],
    ["What's your name?", "Anong pangalan mo?", "Antonaa i ngaran ka/nga?"],
    ["My name is…", "Ang pangalan ko ay si…", "Aya ngaran aken na si…"],
    ["Goodbye", "Ba-bye", "Na gyuto"],
  ]),
  cuisine: [
    { name: "Piyaparan a Manok", description: "Chicken cooked in coconut milk, turmeric and palapa, then sautéed with grated coconut.", type: "Meal", method: "Sauté" },
    { name: "Pater", description: "Steamed rice wrapped in banana leaves, topped with savory fillings like adobo chicken, piyaparan, or kagikit.", type: "Meal" },
    { name: "Palapa", description: "Condiment of pounded sakurab (native scallion), chilies and ginger.", type: "Condiment", method: "Raw (pounded)" },
    { name: "Riyandang / Rendang", description: "Spicy beef simmered with palapa and coconut.", type: "Meal", method: "Sauté" },
    { name: "Inaloban a Sda", description: "Grilled fish (often tilapia) simmered in vibrant yellow coconut sauce.", type: "Meal", method: "Sauté & simmer" },
    { name: "Badak / Iniletha a Badak", description: "Unripe jackfruit cooked in turmeric-infused broth.", type: "Meal", method: "Soup" },
    { name: "Biyaring / Piyaparan a Udang", description: "Shrimp in rich coconut sauce with turmeric and spices.", type: "Meal", method: "Sauté" },
    { name: "Dodol", description: "Sticky sweet rice cake of glutinous rice flour, coconut milk and sugar.", type: "Dessert", method: "Stirred" },
    { name: "Browa", description: "Soft, lightly sweet sponge-like cake enjoyed with coffee or tea.", type: "Dessert", method: "Baking" },
    { name: "Pakbol", description: "Cooking bananas in crispy batter, fried golden and sugared.", type: "Dessert", method: "Deep frying" },
    { name: "Tamokonsi", description: "Chewy fried dessert with a distinctive intertwined web shape.", type: "Dessert", method: "Deep frying" },
    { name: "Amik", description: "Chewy deep-fried treat of rice flour and ground pili with coconut milk and sugar.", type: "Dessert", method: "Deep frying" },
    { name: "Tiyatheg", description: "Crunchy noodle-like roll made from ground rice powder and brown sugar.", type: "Dessert", method: "Frying" },
    { name: "Balolon", description: "Delicate crepe (Tausug 'Daral') filled with sweetened coconut.", type: "Dessert", method: "Pan-fried" },
    { name: "Lokatis", description: "Crisp-chewy fried rice/corn flour treat coated in sugar with a chocolate-like note.", type: "Dessert", method: "Frying & boiling" },
    { name: "Tapay", description: "Fermented rice or cassava — soft, pungent, sweet-tangy.", type: "Snack", method: "Fermentation" },
  ],
  literature: [
    { name: "Darangen", description: "Epic chant centered on Prince Bantugan and the Maranao sultanates; blends honor, family loyalty, bravery and pre-Islamic traditions with Islamic values.", type: "Epic" },
    { name: "Bayok", description: "Spontaneous poetic chant performed at coronations and enthronements, usually by a woman performer (Onor) with guitar accompaniment.", type: "Poetic Chant" },
    { name: "Sarsila / Tarsila", description: "Genealogical narratives of clans — origins, marriages, and foundation myths — recited at sultanate gatherings, weddings, and reunions.", type: "Genealogy" },
    { name: "Agamaniyog Folktales", description: "Folktales set in the fictional world of Agamaniyog (from 'Agama' = community and 'Niyog' = coconut).", type: "Folktale" },
  ],
  music: [
    { name: "Kulintang", description: "Row of small horizontally-laid gongs, central to the kulintang ensemble.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Agung", description: "Large suspended gong giving deep resonance and rhythmic foundation.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Dabakan", description: "Single-headed wooden drum with animal skin, played with sticks to support the ensemble.", function: "Social celebrations, courtship, ceremonies" },
  ],
  textiles: [
    { name: "Langkit", description: "Strip of handwoven tapestry with intricate geometric patterns and vibrant colors.", category: "textile" },
    { name: "Malong", description: "Versatile tubular garment worn by men and women — clothing, blanket, wrap or carry cloth.", category: "attire" },
    { name: "Landap", description: "Silk tubular garment with simple Langkit pattern, used in cultural ceremonies.", category: "attire" },
    { name: "Gura", description: "Traditional cap with langkit design worn by men, similar to caps in SE Asian Muslim communities.", category: "attire" },
    { name: "Dyukit", description: "Enthronement headdress worn by Sultans and Datus.", category: "attire" },
  ],
  dances: [
    { name: "Singkil", description: "Royal dance of a Bae maneuvering through clashing bamboo poles; story-heavy with princess fans, prince and varying ensembles.", function: "Courtship & celebration", music: "Kulintang ensemble" },
    { name: "Kapagapir-apir / Pagapir", description: "Women's dance with graceful fan movements emphasizing tiny kini-kini steps.", function: "Entertainment & celebration", music: "Kulintang ensemble" },
    { name: "Kappa Malong-malong", description: "Demonstrates the many ways to wear a Malong/Landap.", function: "Demonstration & celebration", music: "Kulintang ensemble" },
    { name: "Sagayan", description: "War dance honoring Prince Bantugan, dramatizing Darangen tales.", function: "War dance & celebration", music: "Kulintang ensemble" },
  ],
  visualArts: [
    { name: "Okir", description: "Geometric and flowing motif used in attire and crafts. Common figures: Sarimanok, Naga, Pako Rabong.", artForm: "Design motif" },
    { name: "Sarimanok", description: "Legendary bird, also a wood-carved craft typically depicted with a fish in its beak.", artForm: "Wood sculpture" },
    { name: "Panolong", description: "Carved projecting beam end of a Torogan royal house, depicting Naga and Okir.", artForm: "Wood carving / architectural ornament" },
    { name: "Baor", description: "Wooden treasure chest (Narra/Basudan) inlaid with cut Tipay shells and Okir designs.", artForm: "Wood carving / furniture" },
    { name: "Kris", description: "Wavy-bladed sword used as weapon and ceremonial prop by men.", artForm: "Metalcraft & wood carving" },
    { name: "Kampilan", description: "Long straight sword, used as weapon and ceremonial prop.", artForm: "Metalcraft & wood carving" },
    { name: "Antangan", description: "Wooden stand for kulintang gongs, decorated with Okir.", artForm: "Wood carving" },
    { name: "Gadur", description: "Cast brass jar inlaid with silver, used to present wedding gifts from the groom's family.", artForm: "Metalcraft" },
  ],
};

// ---------------- MAGUINDANAO ----------------
const maguindanao: TribeContent = {
  population: "1.3 million (2020)",
  location: "Maguindanao del Sur & Maguindanao del Norte (Pulangi River floodplains)",
  overview:
    "Meaning 'people of the flood plain,' the Maguindanao are a major Muslim ethnolinguistic group inhabiting the Pulangi River valley in Mindanao. Historically known for a powerful sultanate, the culture is rooted in Islam, traditional craftsmanship, and agriculture.",
  languageName: "Maguindanaon",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Danao",
  dialects: "Ilud, Laya, Biwangen",
  writingSystem: "Kirim Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Maranao, Iranun",
  greetings: baseGreetings([
    ["Hello", "Hello", "Salam / Assalaamu Alaykum"],
    ["Good morning", "Magandang umaga", "Mapia mapita"],
    ["Good noon", "Magandang tanghali", "Mapia maudtu"],
    ["Good afternoon", "Magandang hapon", "Mapia malulem"],
    ["Good evening", "Magandang gabi", "Mapia magabi"],
    ["How are you?", "Kamusta ka?", "Ngin i betad engka?"],
    ["I'm fine", "Mabuti naman", "Mapia bun"],
    ["Thank you", "Salamat", "Sukran"],
    ["Long time no see", "Matagal na tayong di nagkita", "Nauget tanu den dala nakapagilaya"],
    ["What's your name?", "Anong pangalan mo?", "Ngin i ngala nengka?"],
    ["My name is…", "Ang pangalan ko ay si…", "Ngala ku a…"],
    ["Goodbye", "Ba-bye", D],
  ]),
  cuisine: [
    { name: "Pastil", description: "Steamed rice topped with shredded sautéed chicken, fish or beef, wrapped in banana leaves.", type: "Meal", method: "Sauté" },
    { name: "Linigil", description: "Native chicken or goat curry rich with coconut, palapa and turmeric.", type: "Meal", method: "Sauté" },
    { name: "Sinina", description: "Beef or goat stew in coconut milk with potatoes, turmeric and palapa — served at Kalilang and Kanduli.", type: "Meal", method: "Stew" },
    { name: "Tinapayan", description: "Salted fish with fermented rice, traditionally made from sun-dried Pangus.", type: "Meal", method: "Sauté" },
    { name: "Plil", description: "Cake-like pastry made from native banana (kamison/saba/cardaba).", type: "Dessert", method: "Deep frying" },
    { name: "Bulibid", description: "Chewy pastry of pounded glutinous rice, twisted and topped with sugar or molasses.", type: "Dessert", method: "Deep frying" },
    { name: "Kumkonsi", description: "Maguindanaon name for Tamokonsi — chewy fried rice-flour treat.", type: "Dessert", method: "Deep frying" },
    { name: "Betengan", description: "Chewy sticky-rice ball with brown-sugar filling, topped with grated coconut.", type: "Dessert", method: "Boiling" },
    { name: "Binayo a Saging", description: "Pounded cooking bananas with grated coconut and brown sugar.", type: "Snack / Meal", method: "Pounding" },
    { name: "Panyalam", description: "Fried rice pancake of glutinous rice, muscovado/brown sugar and coconut milk.", type: "Dessert", method: "Deep frying" },
    { name: "Bal'bed a Inti", description: "Dough wrapped in banana leaf with white/black pulot sugar filling.", type: "Dessert", method: "Steaming" },
    { name: "Wagit", description: "Sticky rice cake cooked in fresh coconut milk with muscovado.", type: "Dessert", method: "Steaming" },
  ],
  literature: [
    { name: "Indarapatra and Sulayman", description: "Epic of a king who sends his brother to slay four monsters of Mindanao; Sulayman dies and is revived with heavenly water, peace is restored.", type: "Epic" },
    { name: "Bayuk", description: "Lyrical poetry, chanting and storytelling expressing love, wisdom and oral history — common across Danaw peoples." },
  ],
  music: [
    { name: "Kulintang", description: "Row of small horizontally-laid gongs, central to the kulintang ensemble.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Agung", description: "Large suspended gong providing deep resonance and rhythmic foundation.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Dabakan", description: "Single-headed wooden drum with animal skin played with sticks.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Gandingan", description: "Set of four large thin-rimmed hanging 'talking gongs' used to convey messages.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Babandil", description: "Medium knobbed gong serving as the ensemble's timekeeper, played with bamboo sticks.", function: "Timekeeping in the ensemble" },
  ],
  textiles: [
    { name: "Inaul", description: "Loom-woven silk fabric, often with metallic threads. Patterns include panigabi, makabimban, binaludto and binaludan (ikat).", category: "textile" },
    { name: "Malong (Inaul)", description: "Tubular Maguindanaon garment incorporating Inaul designs.", category: "attire" },
    { name: "Tubaw", description: "Hand-woven square head-wrap with geometric patterns worn by men; the way it is tied signals status.", category: "attire" },
    { name: "Tendong", description: "Fine headscarf or veil with embroidery/lace borders worn by women in daily and ceremonial life.", category: "attire" },
  ],
  dances: [
    { name: "Silong sa Ganding", description: "Four ladies represent the four gandingan gongs with precise hand and footwork that accelerates and mimics the human voice.", function: "Courtship & celebration", music: "Kulintang ensemble" },
    { name: "Asik", description: "Royal court dance of feminine grace, embodying Maguindanaon royal beauty.", function: "Courtship & celebration", music: "Kulintang ensemble" },
    { name: "Sagayan", description: "War dance shared with the Maranao, depicting Datu Bantugan's adventures.", function: "War dance & celebration", music: "Kulintang ensemble" },
    { name: "Kadsayap", description: "Courtship dance from Salunayan, Midsayap; performers wear sayap hats — story of a princess and her Manobo love.", function: "Courtship & celebration", music: "Kulintang ensemble" },
    { name: "Kadtendong", description: "Showcases the many ways women wear the tendong; often paired with Kadtubaw.", function: "Celebration", music: "Kulintang ensemble" },
    { name: "Kadtubaw", description: "Centers on the hand-woven tubaw worn by men.", function: "Cultural demonstration & celebration", music: "Kulintang ensemble" },
    { name: "Kambuyang", description: "Women's fan dance ('buyang' = fan) showing grace and royal elegance.", function: "Cultural demonstration & celebration", music: "Kulintang ensemble" },
    { name: "Dulang", description: "Courtship and thanksgiving dance featuring the talam (brass tray) and tudong (food cover).", function: "Cultural demonstration & celebration", music: "Kulintang ensemble" },
    { name: "Kappa Malong-malong", description: "Maguindanaon version using Inaul malong instead of Landap.", function: "Cultural demonstration & celebration", music: "Kulintang ensemble" },
  ],
  visualArts: [
    { name: "Kampilan", description: "Heavy single-edged long sword with dual-pointed tip and crocodile/mythic-creature hilt.", artForm: "Metalcraft (weaponry)" },
    { name: "Talam", description: "Hand-engraved brass tray for serving food at Kanduli and royal gatherings, paired with a Tudong cover.", artForm: "Metalcraft / basketry" },
    { name: "Antangan", description: "Carved wooden frame for kulintang gongs, decorated with okir motifs and bright colors.", artForm: "Woodcraft / furniture" },
    { name: "Sinilatan", description: "Ceremonial umbrella of vibrant fabric with embroidery, beads and tassels — used in royal weddings to shield the couple.", artForm: "Textile craft / ceremonial art" },
  ],
};

// ---------------- IRANUN ----------------
const iranun: TribeContent = {
  population: "~250,000",
  location: "Scattered across Zamboanga, Lanao and Maguindanao provinces (coastal)",
  overview:
    "The Iranun (Iraun, Illanun) are a Moro ethnolinguistic group of Mindanao's coasts, historically renowned as seafarers and traders across Southeast Asia. Closely related to other Danao groups (Maranao, Maguindanao) in language, customs and Islamic traditions.",
  languageName: "Iranun",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Danao",
  dialects: "None",
  writingSystem: "Kirim Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Maguindanaon, Maranao",
  greetings: baseGreetings([
    ["Hello", "Hello", "Salam / Assalaamu Alaykum"],
    ["Good morning", "Magandang umaga", D],
    ["Good noon", "Magandang tanghali", D],
    ["Good afternoon", "Magandang hapon", D],
    ["Good evening", "Magandang gabi", D],
    ["How are you?", "Kamusta ka?", "Ib'atadiyan"],
    ["I'm fine", "Mabuti naman", D],
    ["Thank you", "Salamat", D],
    ["Long time no see", "Matagal na tayong di nagkita", D],
    ["What's your name?", "Anong pangalan mo?", "'Ntuna i ngaran ningka"],
    ["My name is…", "Ang pangalan ko ay si…", "Ngaran ko si…"],
    ["Goodbye", "Ba-bye", D],
  ]),
  cuisine: [
    { name: "Paster", description: "Steamed rice topped with sautéed fish (commonly kagikit), chicken or beef, wrapped in banana leaves.", type: "Meal", method: "Sauté" },
    { name: "Tipas", description: "Sweet, crunchy chip-like Iranun snack of flour (sometimes rice flour), sugar and eggs, deep-fried crisp.", type: "Snack", method: "Frying" },
    { name: "Tiyula Itum", description: "Black braised beef/goat soup using charred coconut — Tausug-origin dish enjoyed by Iranuns.", type: "Meal", method: "Braising" },
  ],
  literature: [
    { name: "Indarapatra and Sulayman", description: "Shared Danao epic about brothers slaying four monsters and restoring peace to Mindanao.", type: "Epic" },
  ],
  music: [],
  textiles: [],
  dances: [],
  visualArts: [],
};

// ---------------- TAUSUG ----------------
const tausug: TribeContent = {
  population: "1.8 million",
  location: "Sulu Archipelago",
  overview:
    "Predominantly Muslim Austronesian people of the Sulu Archipelago, with communities in Sabah and North Kalimantan. Known as the 'people of the current,' historically renowned for bravery and the legacy of the Sulu Sultanate.",
  languageName: "Bahasa Sug / Sinug",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Visayan → South Visayan",
  dialects: "None",
  writingSystem: "Jawi Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Butuanon, Surigaonon",
  greetings: baseGreetings([
    ["Hello", "Hello", "Assalaamu Alaykum"],
    ["Good morning", "Magandang umaga", "Marayaw maynaat"],
    ["Good noon", "Magandang tanghali", D],
    ["Good afternoon", "Magandang hapon", "Marayaw mahapun"],
    ["Good evening", "Magandang gabi", "Marayaw dum"],
    ["How are you?", "Kamusta ka?", "Maunu-unu nakaw?"],
    ["I'm fine", "Mabuti naman", "Marayaw da"],
    ["Thank you", "Salamat", "Magsukul"],
    ["Long time no see", "Matagal na tayong di nagkita", "Malugay na kita uway nakapagkita"],
    ["What's your name?", "Anong pangalan mo?", "Hisiyu in ngan mu?"],
    ["My name is…", "Ang pangalan ko ay si…", "In ngan ku…"],
    ["Goodbye", "Ba-bye", D],
  ]),
  cuisine: [
    { name: "Tiyula Itum", description: "Soup of braised beef or goat with charred coconut giving a distinct black color.", type: "Meal", method: "Braising" },
    { name: "Piyanggang Manok", description: "Chicken marinated and cooked with pamapa and burnt-coconut powder for a black, smoky finish.", type: "Meal", method: "Grilling" },
    { name: "Beef Piassak", description: "Beef simmered in coconut milk and spices, often featuring liver.", type: "Meal", method: "Braising" },
    { name: "Satti", description: "Grilled meat skewers with thick sweet-spicy red sauce and rice (often ta'mu or junay).", type: "Meal", method: "Grilling" },
    { name: "Lokot-Lokot / Jaa", description: "Crispy deep-fried rice-flour and sugar snack.", type: "Snack", method: "Frying" },
    { name: "Daral", description: "Crepe filled with sweetened grated coconut, popular across Moro communities.", type: "Snack", method: "Pan-fry / griddling" },
    { name: "Putli Mandi", description: "Steamed rice cakes with grated coconut filling, served with fresh coconut shavings.", type: "Snack", method: "Steaming" },
    { name: "Pamapa", description: "Staple spice paste of turmeric, ginger, garlic and shallots.", type: "Condiment", method: "Sauté" },
  ],
  literature: [
    { name: "Parang Sabil Kissa", description: "Metrical romances/ballads of heroism and martyrdom emphasizing bravery and devotion.", type: "Ballad" },
    { name: "Kissa", description: "Narratives including salsila, kaawn kissa, usulan kissa and katakata.", type: "Narrative" },
    { name: "Tarasul", description: "Rhyming verses conveying moral advice, philosophy or love.", type: "Poetry" },
  ],
  music: [
    { name: "Kulintangan", description: "Row of small horizontally-laid gongs, central to the ensemble.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Gandang", description: "Cylindrical wooden drum with skin membranes — primary percussion of Sulu music.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Agong", description: "Large metal gong with deep resonance, used in ensembles.", function: "Social celebrations, ceremonies" },
    { name: "Gabbang", description: "Bamboo xylophone typically played by women, producing light melodies.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Biyula", description: "Locally adapted violin-like instrument influenced by Western music.", function: "Social celebrations, ceremonies" },
  ],
  textiles: [
    { name: "Pis Syabit", description: "Handwoven square cloth worn by men, with intricate geometric patterns in red, yellow, green and black.", category: "textile" },
    { name: "Kandit", description: "Belt or sash worn with formal attire, sometimes decorated with beads or metal pieces.", category: "textile" },
    { name: "Badu", description: "Tight long-sleeved blouse for women, often silk/satin with embroidery.", category: "attire" },
    { name: "Badu Lapi", description: "Short fitted jacket for men, plain but elegant.", category: "attire" },
    { name: "Sawal", description: "Loose pants for ease of movement, especially in dances.", category: "attire" },
  ],
  dances: [
    { name: "Pangalay", description: "Slow graceful dance of flexible arm/hand movements, sometimes using janggay metal nail extensions.", function: "Social gatherings, weddings, celebrations", music: "Kulintang ensemble" },
    { name: "Pangalay ha Agong", description: "Variation performed atop a large gong, demanding extreme balance and control.", function: "Festivities & celebrations", music: "Kulintang ensemble" },
    { name: "Pangasik", description: "Dramatic dance of a female attendant tending to a panglima or sultan.", function: "Royal ceremonies" },
  ],
  visualArts: [
    { name: "Ukkil (Okir)", description: "Flowing curvilinear plant motifs adapted by the Tausug for weapon handles, houses and ceremonial objects.", artForm: "Wood carving / decorative art" },
    { name: "Sunduk", description: "Carved wooden grave markers with symbolic ukil motifs indicating identity, status or gender.", artForm: "Wood carving / funerary art" },
    { name: "Sakayan", description: "Traditional boat with intricate carvings on prow and hull — manok-manok birds, ajong-ajong and mata.", artForm: "Wood carving / boat ornamentation" },
    { name: "Tutup", description: "Circular plate cover of coconut and buri leaves with colored pandan strips.", artForm: "Basketry / decorative craft" },
  ],
};

// ---------------- YAKAN ----------------
const yakan: TribeContent = {
  population: "~200,000",
  location: "Basilan Island and parts of Zamboanga",
  overview:
    "Indigenous Muslim ethnolinguistic group of Basilan, renowned for intricate weaving, vibrant traditional clothing and an agricultural way of life.",
  languageName: "Yakan / Yakan Sinupan",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Sama-Bajaw",
  dialects: "None",
  writingSystem: "Jawi Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Sinama (Sama, Badjao)",
  greetings: baseGreetings([
    ["Hello", "Hello", "Salam / Ohah"],
    ["Good morning", "Magandang umaga", D],
    ["Good noon", "Magandang tanghali", D],
    ["Good afternoon", "Magandang hapon", "Kohap"],
    ["Good evening", "Magandang gabi", D],
    ["How are you?", "Kamusta ka?", "Sainge ru kite? / Ku ingge' ro kew"],
    ["I'm fine", "Mabuti naman", "Hapdu' isab"],
    ["Thank you", "Salamat", "Magsukul"],
    ["Long time no see", "Matagal na tayong di nagkita", D],
    ["What's your name?", "Anong pangalan mo?", "Sine alen nu?"],
    ["My name is…", "Ang pangalan ko ay si…", "En ku si…"],
    ["Goodbye", "Ba-bye", "Maas salam"],
  ]),
  cuisine: [
    { name: "Panyalam / Panyam", description: "Fried rice cake of ground glutinous rice, muscovado and coconut milk with crispy lacy edges.", type: "Dessert / Snack", method: "Deep frying" },
    { name: "Ja / Lokot-lokot", description: "Crunchy mesh-like rice-flour delicacy dripped through a perforated coconut shell into hot oil.", type: "Dessert", method: "Deep frying" },
    { name: "Dulang", description: "Ceremonial platter of yellow rice surrounded by fish, chicken and vegetables for weddings/feasts.", type: "Meal (platter)", method: "Steaming & sautéing" },
    { name: "Nasi' Kuning", description: "Fragrant yellow rice with fresh turmeric and coconut milk — centerpiece of festivities.", type: "Meal", method: "Steaming" },
    { name: "Kilawin Sda", description: "Fish 'cooked' in vinegar/citrus with ginger, onions and chili.", type: "Side dish", method: "Raw (marinated)" },
    { name: "Lasa", description: "Spicy laksa-like noodle soup reflecting maritime trade.", type: "Meal", method: "Boiling / simmering" },
  ],
  literature: [
    { name: "Kata-kata", description: "Oral storytelling and proverbs preserving history, morals and ancestral wisdom.", type: "Oral folk tradition" },
    { name: "Untukun", description: "Short metaphorical riddles used for play and social bonding.", type: "Riddles" },
  ],
  music: [
    { name: "Kwintangan Kayu", description: "Five wooden logs hung horizontally, played by women to celebrate or in the fields.", function: "Festivals & rituals" },
    { name: "Tuntungan", description: "Earthenware jar suspended over a wooden beam, struck with sticks during harvest celebrations.", function: "Rituals, festivities, weddings" },
    { name: "Tagunggo", description: "Ensemble of brass gongs accompanying war dances and celebrations.", function: "Festivals, weddings, rituals" },
    { name: "Gabbang", description: "Bamboo xylophone often played by women for entertainment or courtship.", function: "Social gatherings, courtship" },
    { name: "Kulaing", description: "Bamboo jaw's harp for subtle messages and intimate music.", function: "Courtship, solo performance" },
  ],
  textiles: [
    { name: "Tennun", description: "General Yakan handweaving — celebrated for complex geometry and bold color.", category: "textile" },
    { name: "Bunga Sama", description: "Pattern inspired by python skin or symmetrical florals, used on runners and bags.", category: "textile" },
    { name: "Pussuk Labbung", description: "Saw-tooth border pattern symbolizing mountains or bamboo shoots.", category: "textile" },
    { name: "Badu Lapi", description: "Tight long-sleeved jacket worn by men and women, often with gold buttons.", category: "attire" },
    { name: "Sawal", description: "Tight trousers with striped pola on the lower half, tucked into a waist sash.", category: "attire" },
    { name: "Kandit", description: "Long red sash wrapped around the waist to secure the trousers.", category: "attire" },
    { name: "Saputangan", description: "Highly intricate square headcloth — the most difficult Yakan fabric to weave.", category: "attire" },
  ],
  dances: [
    { name: "Tumahik", description: "Men's war dance simulating mock battle with shield and spear or kris.", function: "Ritual / demonstration of bravery", music: "Tagunggo (gong ensemble)" },
    { name: "Paunjalay", description: "Slow graceful dance, sometimes performed with janggay fingernail extensions.", function: "Wedding ceremonies", music: "Tagunggo" },
    { name: "Pansak", description: "Wedding dance with slow deliberate movements, often emphasizing janggay fingernails.", function: "Wedding ceremony & celebration", music: "Tagunggo (gong ensemble)" },
  ],
  visualArts: [
    { name: "Pussuk Labbung", description: "Sawtooth motif representing bamboo shoots or mountain peaks, used on textiles and wood.", artForm: "Geometric motif / textile & wood design" },
    { name: "Sunduk", description: "Wooden grave markers with stylized geometric or human-like forms (male) and comb-like forms (female).", artForm: "Wood carving / funerary art" },
    { name: "Tanyāk-tanyāk", description: "Bridal face-painting with rice-flour white dots and diamond patterns to enhance beauty and ward off evil.", artForm: "Body art / ceremonial painting" },
    { name: "Tutup Hoss", description: "Cone-shaped food cover of palm leaves and bamboo, decorated with layered fabrics.", artForm: "Basketry / decorative craft" },
    { name: "Luma' Ornamentation", description: "Carvings and woven panels on Yakan houses — geometric incisions distinguishing Yakan architecture.", artForm: "Architectural carving" },
  ],
};

// ---------------- SAMA (Sama Diliya) ----------------
const sama: TribeContent = {
  population: "~500,000",
  location: "Tawi-Tawi archipelago",
  overview:
    "The Sama Diliya are land-oriented, predominantly Islamic Sama people of the southern Philippines, particularly the Tawi-Tawi archipelago.",
  languageName: "Sinama (Diliya)",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Sama-Bajaw",
  dialects: "Central (Sama Sibutu'), Southern (Sama Simunul), Northern (Sama Balangingi)",
  writingSystem: "Jawi Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Yakan, Bajau Laut",
  greetings: baseGreetings([
    ["Hello", "Hello", "Salam / Helu"],
    ["Good morning", "Magandang umaga", "Hap subu"],
    ["Good noon", "Magandang tanghali", "Hap luhul"],
    ["Good afternoon", "Magandang hapon", "Hap kohap"],
    ["Good evening", "Magandang gabi", "Hap sangem"],
    ["How are you?", "Kamusta ka?", "Innan kabar nu? / Magano-ano na kew?"],
    ["I'm fine", "Mabuti naman", "Hap du isab / Marayaw du"],
    ["Thank you", "Salamat", "Magsukul"],
    ["Long time no see", "Matagal na tayong di nagkita", "Dugay na kita' nion / Taha' na waktu"],
    ["What's your name?", "Anong pangalan mo?", "Sine on nu?"],
    ["My name is…", "Ang pangalan ko ay si…", "On ku si…"],
    ["Goodbye", "Ba-bye", "Mag-onat na aku / Pajalan na aku"],
  ]),
  cuisine: [
    { name: "Pyanggang", description: "Chicken or fish rubbed with charred-coconut paste and spices for a black, smoky finish.", type: "Meal", method: "Grilling & simmering" },
    { name: "Tiula Itum", description: "Beef/goat soup flavored with burnt coconut, ginger, turmeric and lemongrass.", type: "Meal", method: "Soup / simmering" },
    { name: "Sianglag", description: "Toasted grated cassava — a long-lasting travel food and staple side dish.", type: "Staple", method: "Toasting / dry sautéing" },
    { name: "Ja / Lokot-lokot", description: "Mesh-like rice cake of ground rice and brown sugar, served at festivals and weddings.", type: "Dessert / Snack", method: "Deep frying" },
    { name: "Oko-oko", description: "Spiced rice cooked inside a sea urchin (tehe'-tehe') shell, infused by the gonads.", type: "Meal (pocket meal)", method: "Boiling" },
    { name: "Pali Kambing (Tibobol)", description: "Sweet deep-fried banana balls of mashed banana, flour and sugar.", type: "Dessert / Snack", method: "Deep frying" },
    { name: "Juwalan", description: "Mature bananas dipped in flour-water batter and fried; paired with native coffee.", type: "Snack", method: "Deep frying" },
    { name: "Baulo", description: "Small flower-shaped sponge cake served at Maulud and weddings.", type: "Dessert", method: "Baking" },
    { name: "Panyalam / Panyam", description: "Fried rice pancake with lacey edges from ground rice and brown sugar.", type: "Dessert", method: "Deep frying" },
  ],
  literature: [
    { name: "Kissa", description: "Long narratives or chronicles of sultans, the spread of Islam and historical events.", type: "Historical narrative" },
    { name: "Parang Sabil", description: "Epic ballads of heroes who fought colonial invaders, emphasizing bravery and martyrdom.", type: "Heroic ballad" },
  ],
  music: [
    { name: "Kulintangan", description: "Set of small gongs in a row, with rhythmic patterns unique to the Sama.", function: "Festivals, weddings, healing rituals" },
    { name: "Gabbang", description: "Bamboo xylophone widely used for entertainment and traditional songs.", function: "Social gatherings, courtship" },
    { name: "Biula", description: "Four-stringed traditional violin used to accompany singers.", function: "Entertainment" },
  ],
  textiles: [
    { name: "Bunga-sama", description: "Sama weaving design with geometric patterns representing nature or celestial bodies.", category: "textile" },
    { name: "Habi-Sama", description: "Handwoven cloth used for sashes and decorative pieces.", category: "textile" },
    { name: "Badu Biatawi", description: "Tight blouse for women adorned with tambuku gold buttons, paired with a wrap skirt.", category: "attire" },
    { name: "Sablay", description: "Loose long-sleeved upper garment for women in silk or fine cotton.", category: "attire" },
  ],
  dances: [
    { name: "Igal", description: "Fundamental Sama dance with wave-like arms and hyper-extended fingers.", function: "Celebration, social gathering", music: "Kulintangan or Gabbang" },
    { name: "Igal Tariray", description: "Fast-paced Igal often using bamboo castanets or rhythmic clapping.", function: "Entertainment", music: "Gabbang" },
    { name: "Igal Janggay", description: "Igal variation using long curved metal fingernails.", function: "Ceremonial / performance" },
  ],
  visualArts: [
    { name: "Ukkil", description: "Fluid leaf-like decorative carving on house eaves (panolong), grave markers and tools.", artForm: "Wood carving / decorative art" },
    { name: "Sunduk", description: "Elaborate grave markers — male upright/cylindrical, female flat and board-like with scalloped edges.", artForm: "Funerary art" },
    { name: "Tepo", description: "Pandan-leaf mat weaving with vibrant colors and complex geometric striping.", artForm: "Weaving / basketry" },
  ],
};

// ---------------- BADJAO (Sama Dilaut) ----------------
const badjao: TribeContent = {
  population: "~600,000",
  location: "Tawi-Tawi, Sulu and Basilan",
  overview:
    "Indigenous maritime people known as 'Sea Gypsies' or 'Sama Dilaut,' traditionally living on houseboats or stilt houses across the Sulu archipelago, Malaysia and Indonesia. Expert fishermen and free-divers.",
  languageName: "Sinama (Sama Dilaut)",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Sama-Bajaw",
  dialects: "Sea (Sama Dilaut), Shore (Sama Bihing), Inland (Sama Gimbahanun)",
  writingSystem: "Jawi Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Sama-Bajaw (Yakan, Sinama Diliya)",
  greetings: baseGreetings([
    ["Hello", "Hello", "Salam / Helu"],
    ["Good morning", "Magandang umaga", "Hap subu"],
    ["Good noon", "Magandang tanghali", "Hap luhul"],
    ["Good afternoon", "Magandang hapon", "Hap kohap"],
    ["Good evening", "Magandang gabi", "Hap sangem"],
    ["How are you?", "Kamusta ka?", "Magano-ano na kew?"],
    ["I'm fine", "Mabuti naman", "Hap du isab / Marayaw du"],
    ["Thank you", "Salamat", "Magsukul"],
    ["Long time no see", "Matagal na tayong di nagkita", "Taha' na waktu eh kita'"],
    ["What's your name?", "Anong pangalan mo?", "Sine on nu?"],
    ["My name is…", "Ang pangalan ko ay si…", "On ku si…"],
    ["Goodbye", "Ba-bye", "Mag-onat na aku / Pajalan na aku"],
  ]),
  cuisine: [
    { name: "Piyanggang Dilaut", description: "Fresh fish rubbed with charred-coconut paste and spices, deeply tied to marine life.", type: "Meal", method: "Grilling / simmering" },
    { name: "Kiyampao", description: "Dried stingray or shark grilled or sautéed with tomatoes and onions; staple for sea voyages.", type: "Meal / Staple", method: "Drying & grilling" },
    { name: "Sianglag", description: "Toasted grated cassava (panggi) often eaten with fresh sea urchin or grilled fish.", type: "Staple", method: "Toasting / dry sautéing" },
    { name: "Ja / Lokot-lokot", description: "Crunchy golden 'nest' of fine rice flour for weddings and Hari-raya.", type: "Snack / Dessert", method: "Deep frying" },
    { name: "Oko-oko", description: "Heritage dish: spiced rice stuffed in cleaned sea urchin shell and boiled until briny-creamy.", type: "Meal (pocket meal)", method: "Boiling" },
    { name: "Tayum / Tehe'-tehe'", description: "Fresh sea urchin gonads eaten raw, often with sianglag and calamansi.", type: "Delicacy", method: "Raw / fresh" },
    { name: "Agahl-agahl", description: "Eucheuma seaweed salad with vinegar, ginger, onions and bird's eye chili.", type: "Side dish / Salad", method: "Blanching / marinating" },
    { name: "Panyalam", description: "Fried rice pancake with raised center and frilly edges from ground rice and brown sugar.", type: "Dessert / Snack", method: "Deep frying" },
    { name: "Tompe / Tampi", description: "Fried mashed cassava patties for breakfast or travel.", type: "Staple / Snack", method: "Shallow frying" },
  ],
  literature: [
    { name: "Kata-kata", description: "Oral chanted narratives of mythical heroes, sea spirits and Sama Dilaut origins.", type: "Oral epic / folklore" },
    { name: "Iko-Iko", description: "Oral tradition of morality, harmony and respect, blending culture with religious teaching.", type: "Didactic oral tradition" },
  ],
  music: [
    { name: "Tagunggo", description: "Rhythmic kulintangan music for the Igal dance and community signaling.", function: "Festivals, rituals" },
    { name: "Gabbang", description: "Bamboo xylophone — the most iconic Sama instrument for songs and courtship.", function: "Entertainment, social gatherings" },
    { name: "Biula", description: "Traditional violin leading folk-song melodies with a wavering tone.", function: "Accompaniment / social events" },
  ],
  textiles: [
    { name: "Lepa-lepa Art", description: "Intricate carvings on traditional houseboats — the Sama Dilaut's primary 'visual fabric.'", category: "textile" },
    { name: "Hapi-Sama", description: "Simple colorful cloth used as sashes or headbands (panyul).", category: "textile" },
    { name: "Pataho", description: "Vibrant tube skirt/sarong worn by both men and women for ease of movement on boats.", category: "attire" },
    { name: "Badu Lapi", description: "Collarless short- or long-sleeved shirt for men, paired with loose sawwal trousers.", category: "attire" },
  ],
  dances: [
    { name: "Igal", description: "Iconic Sama Dilaut dance mimicking the sea and seabirds with extreme wrist and finger flexibility.", function: "Social / celebratory", music: "Kulintangan or Gabbang" },
    { name: "Igal Janggay", description: "Variant with long curved metal claws on the fingertips amplifying the fanning motions.", function: "Performance / ritual", music: "Gabbang" },
    { name: "Igal Limbayan", description: "Slow soulful version emphasizing the swaying (limbayan) of arms like calm waves.", function: "Traditional performance", music: "Gabbang" },
  ],
  visualArts: [
    { name: "Ukkil", description: "S-shaped or leaf-like patterns on lepa boats, sunduk markers and household items.", artForm: "Wood carving" },
    { name: "Sunduk", description: "Carved grave markers placed on small islands or beaches near sea settlements.", artForm: "Funerary art" },
  ],
};

// ---------------- JAMA MAPUN ----------------
const jamapMapun: TribeContent = {
  population: "~600,000",
  location: "Mapun Island (Cagayan de Sulu), Tawi-Tawi",
  overview:
    "The 'Sama of the West' transitioned from maritime-nomadic to settled agricultural life, famous for cultivating coconuts and rice while maintaining trade links between the Sulu Archipelago and Palawan.",
  languageName: "Pullun Mapun (Sama Mapun)",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Sama-Bajaw → Borneo Coast Bajaw",
  dialects: "None",
  writingSystem: "Jawi Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Sama-Bajaw (Yakan, Sinama Diliya, Sinama Dilaut)",
  greetings: baseGreetings([
    ["Hello", "Hello", "Salam / Helu"],
    ["Good morning", "Magandang umaga", "Hap subu"],
    ["Good noon", "Magandang tanghali", "Hap luhul"],
    ["Good afternoon", "Magandang hapon", "Hap kohap"],
    ["Good evening", "Magandang gabi", "Hap sangem"],
    ["How are you?", "Kamusta ka?", "Magano-ano na kew?"],
    ["I'm fine", "Mabuti naman", "Hap du isab / Marayaw du"],
    ["Thank you", "Salamat", "Magsukul"],
    ["Long time no see", "Matagal na tayong di nagkita", "Taha' na waktu eh kita'"],
    ["What's your name?", "Anong pangalan mo?", "Sine on nu?"],
    ["My name is…", "Ang pangalan ko ay si…", "On ku si…"],
    ["Goodbye", "Ba-bye", "Mag-onat na aku / Pajalan na aku"],
  ]),
  cuisine: [
    { name: "Sinigapuna", description: "Saffron/turmeric-colored festive rice for religious rituals and community feasts.", type: "Meal / Staple", method: "Steaming / boiling" },
    { name: "Putu / Kinuha", description: "Steamed grated cassava shaped into cakes, eaten as alternative to rice.", type: "Staple", method: "Steaming" },
    { name: "Oko-oko", description: "Spiced rice cooked in sea urchin shell — heritage dish from sea-faring roots.", type: "Meal", method: "Boiling" },
    { name: "Ja / Lokot-lokot", description: "Crispy golden-brown fine rice-flour roll.", type: "Snack / Dessert", method: "Deep frying" },
    { name: "Panyam / Panyalam", description: "Fried rice pancake with lacy edges — a Mapun wedding staple.", type: "Dessert / Snack", method: "Deep frying" },
  ],
  literature: [
    { name: "Kana-kanahan ni Uruhan", description: "Oral legends and origin myths passed down through generations.", type: "Oral legend" },
    { name: "Lunsay Lyrics", description: "Poetic verses chanted during the Lunsay dance for courtship and bonding.", type: "Poetic chant" },
    { name: "Salsila", description: "Genealogical poem performed at weddings, gatherings and reunions.", type: "Genealogy" },
    { name: "Iko-Iko", description: "Didactic oral tradition stressing morality, religious teachings and harmony.", type: "Didactic oral tradition" },
  ],
  music: [
    { name: "Kulintang", description: "Bossed gongs used during wedding processions (ngawin) and cultural festivals.", function: "Festivals, weddings" },
    { name: "Agung", description: "Large gongs used to communicate over distance or call village meetings.", function: "Communication / signaling" },
  ],
  textiles: [
    { name: "Baluy / Tepo", description: "World-renowned pandan mats with complex geometric designs representing the weaver's spirit.", category: "textile" },
    { name: "Buras", description: "Massive handwoven rattan mat (up to 4.5m × 6.5m) — woven by women, painted by men; said to have been gifted by the Sultan of Sulu to the Chinese emperor.", category: "textile" },
    { name: "Lakapan Lapi", description: "Bamboo-strip floor matting bound with rattan, used as percussive accompaniment for the Lunsay dance.", category: "textile" },
    { name: "Habi-Sama", description: "Handwoven textile with geometric patterns for ceremonial sashes.", category: "textile" },
    { name: "Pangalay Dress", description: "Ornate long-sleeved attire for women in vibrant colors for traditional performances.", category: "attire" },
    { name: "Barong Mapun", description: "Indigenous-fabric shirt worn by men during the ngawin (wedding).", category: "attire" },
    { name: "Koko Poteh", description: "White burial cloth used in Islamic funerary rites.", category: "attire" },
  ],
  dances: [
    { name: "Lunsay", description: "Iconic Mapun dance: dancers hold hands in a circle/spiral and rhythmically stamp their feet while singing.", function: "Weddings, courtship", music: "Vocal chanting & stamping" },
    { name: "Pangalay", description: "Graceful slow hand-motion dance shared with other Sulu groups.", function: "Celebration", music: "Kulintang" },
    { name: "Sambulawan", description: "Ceremonial dance recounting historical encounters and folklore.", function: "Ceremonial", music: "Gongs and drums" },
  ],
  visualArts: [
    { name: "Ukkil", description: "Floral/leaf carvings on house eaves and household tools.", artForm: "Decorative art" },
    { name: "Sunduk", description: "Wooden grave markers — male cylindrical/spear-like, female flat and scalloped.", artForm: "Wood carving / funerary art" },
  ],
};

// ---------------- KAGAN (Kalagan) ----------------
const kagan: TribeContent = {
  population: "~130,000",
  location: "Davao Region (scattered, coastal lowlands of the Davao Gulf)",
  overview:
    "An Islamized subgroup of the Mandaya-Mansaka people who converted to Islam in the 19th century via Maguindanaon contact. Primarily agriculturalists; the name comes from 'kaag' meaning 'to inform' or 'bring news.'",
  languageName: "Kinagan",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Mandayan → Mansakan → Western Mansakan",
  dialects: "None",
  writingSystem: "Latin Alphabet (modern)",
  mutualIntelligibility: "Tagakaulo, Mandayan",
  greetings: baseGreetings([
    ["Hello", "Hello", D],
    ["Good morning", "Magandang umaga", D],
    ["Good noon", "Magandang tanghali", D],
    ["Good afternoon", "Magandang hapon", D],
    ["Good evening", "Magandang gabi", D],
    ["How are you?", "Kamusta ka?", D],
    ["I'm fine", "Mabuti naman", D],
    ["Thank you", "Salamat", D],
    ["Long time no see", "Matagal na tayong di nagkita", D],
    ["What's your name?", "Anong pangalan mo?", D],
    ["My name is…", "Ang pangalan ko ay si…", D],
    ["Goodbye", "Ba-bye", D],
  ]),
  cuisine: [
    { name: "Sinigapuna", description: "Signature yellow rice colored with kunig (turmeric) and sautéed in spices, central to Kanduli feasts.", type: "Festive staple", method: "Steaming / boiling" },
    { name: "Amik", description: "Delicate 'bird's nest' fried snack of fine rice-flour batter dripped into hot oil.", type: "Snack / Dessert", method: "Deep frying" },
    { name: "Tinapayan", description: "Maguindanaon-influenced fermented fish (often dalag) seasoned with rice and turmeric.", type: "Side dish / Appetizer", method: "Fermenting" },
    { name: "Panyalam", description: "Sweet fried rice pancake with crispy lacy edges, common at Kagan weddings and Islamic celebrations.", type: "Dessert / Snack", method: "Deep frying" },
    { name: "Nilotuan", description: "Chicken or fish cooked inside bamboo with ginger and coconut milk.", type: "Meal", method: "Bamboo roasting / steaming" },
  ],
  literature: [
    { name: "Salsila (Gugud)", description: "Genealogical narrative tracing Datu ancestry, blending Islamic history with indigenous origins.", type: "Genealogical history" },
    { name: "Daman", description: "Poetic proverbs and symbolic speech used in courtship and family negotiations.", type: "Poetic oral tradition" },
    { name: "Bayok", description: "Chanted verses or songs about heroism or love, shared across Davao and Cotabato.", type: "Narrative chant" },
    { name: "Amanat", description: "Elder teachings on Adat (customary law) and Islamic morality.", type: "Moral / social teaching" },
  ],
  music: [
    { name: "Kulintang", description: "Row of small graduated gongs — primary melodic instrument for weddings and Kanduli.", function: "Festivals, weddings" },
    { name: "Agung", description: "Deep-rimmed gongs historically used to signal emergencies or call to the mosque.", function: "Communication / rhythm" },
    { name: "Kudyapi", description: "Two-stringed boat lute shared with Tagakaulo and Mansaka, used for storytelling and courtship.", function: "Entertainment / courtship" },
  ],
  textiles: [
    { name: "Dagmay", description: "Mandaya/Mansaka abaca ikat used historically by the Kagan before shifting to trade silks and cottons.", category: "textile" },
    { name: "Lumbit", description: "Intricate beadwork on collars and cuffs of traditional blouses, reflecting Mansakan roots.", category: "textile" },
    { name: "Sawal", description: "Loose baggy trousers worn by men and women, often in silk or fine cotton.", category: "attire" },
    { name: "Badu", description: "Tight-fitting blouse for women, often bright with brass buttons or coin decorations.", category: "attire" },
    { name: "Kandit", description: "Long handwoven waist sash with geometric patterns securing the sawal.", category: "attire" },
  ],
  dances: [
    { name: "Kasag", description: "Ritual dance using the Kasag native shield adorned with bells, performed by balyans (healers).", function: "Ritual", music: "Kulintang and bells in the kasag" },
    { name: "Kagan Wedding Dance", description: "Graceful fluid bride-and-groom dance influenced by Sagayan but with softer coastal motion.", function: "Wedding ceremony", music: "Kulintang" },
    { name: "Saut", description: "War dance shared with the Mansaka, reimagined to depict protection of coastal villages.", function: "Ceremonial", music: "Gongs and drums" },
  ],
  visualArts: [
    { name: "Suwat", description: "Decorative wooden comb with beads, mirror pieces and horsehair.", artForm: "Wood carving" },
    { name: "Balyog", description: "Traditional beaded earring.", artForm: "Bead craft" },
    { name: "Lampad", description: "Traditional beaded necklace/neckpiece.", artForm: "Bead craft" },
    { name: "Tikos (Leglets)", description: "Bracelet of thin rattan fibers worn under the knee, believed to strengthen legs and prevent sprains.", artForm: "Bead craft" },
  ],
};

// ---------------- SANGIL (Sangir / Marore) ----------------
const sangil: TribeContent = {
  population: "~130,000",
  location: "Sarangani Province",
  overview:
    "Maritime Moro group originating from the Sangihe Archipelago in Indonesia who migrated to southern Mindanao before Spanish colonization. Master boat-builders and seafarers of the Celebes Sea, recognized as one of the 13 Moro tribes.",
  languageName: "Sangi / Sangirese",
  languageFamily: "Austronesian → Malayo-Polynesian → Sangiric",
  dialects: "Sarangani Sangil, Sangihe",
  writingSystem: "Latin Alphabet (modern)",
  mutualIntelligibility: "Sangiric languages (Talaud, Bantik, Toratan)",
  greetings: baseGreetings([
    ["Hello", "Hello", D],
    ["Good morning", "Magandang umaga", D],
    ["Good noon", "Magandang tanghali", D],
    ["Good afternoon", "Magandang hapon", D],
    ["Good evening", "Magandang gabi", D],
    ["How are you?", "Kamusta ka?", D],
    ["I'm fine", "Mabuti naman", D],
    ["Thank you", "Salamat", D],
    ["Long time no see", "Matagal na tayong di nagkita", D],
    ["What's your name?", "Anong pangalan mo?", D],
    ["My name is…", "Ang pangalan ko ay si…", D],
    ["Goodbye", "Ba-bye", D],
  ]),
  cuisine: [
    { name: "Sagu / Tabaro", description: "Sago palm starch prepared as porridge or baked into dry cakes — the Sangil staple.", type: "Staple", method: "Boiling / baking" },
    { name: "Tinansang", description: "Mashed boiled bananas or cassava with grated coconut and sugar.", type: "Snack / Staple", method: "Boiling / mashing" },
    { name: "Panyalam", description: "Fried rice cake for religious feasts and weddings.", type: "Dessert / Snack", method: "Deep frying" },
  ],
  literature: [
    { name: "Sasahara", description: "Sea-chant or 'secret language' of fishermen and sailors used to commune with nature for safe passage.", type: "Maritime oral tradition" },
    { name: "Salsila", description: "Oral genealogies tracing migration from the Sangihe Islands to Mindanao.", type: "Genealogical history" },
  ],
  music: [
    { name: "Tagonggong", description: "Traditional Sangil drum — the heartbeat of music for dances and rituals.", function: "Ritual, celebration" },
    { name: "Kulintang", description: "Adopted gongs played in faster rhythmic style for festive occasions.", function: "Festivals, weddings" },
    { name: "Bambu / Pahiing", description: "Bamboo flutes and percussion for personal entertainment and serenades.", function: "Entertainment / leisure" },
  ],
  textiles: [
    { name: "Sawal / Saluwal", description: "Loose-fitting trousers — dark for seafaring or bright for festivities.", category: "attire" },
    { name: "Laku Tepu", description: "Long-sleeved gown/tunic with closed neck for both men and women, knee- or ankle-length.", category: "attire" },
    { name: "Pote", description: "Headscarf or bandana for men, tied to indicate status and shield from sea wind.", category: "attire" },
    { name: "Sablay", description: "Loose sash or shoulder cloth worn by women over blouses at formal ceremonies.", category: "attire" },
  ],
  dances: [
    { name: "Gunde", description: "Slow graceful women's dance with refined hand gestures and fans.", function: "Celebration / welcome", music: "Tagonggong and gongs" },
    { name: "Alabadiri", description: "Variation of Gunde performed in formal dress.", function: "Celebrations", music: "Tagonggong and gongs" },
    { name: "Masamper", description: "Community thanksgiving dance with graceful movement, intricate footwork and colorful costumes.", function: "Thanksgiving", music: "Tagonggong" },
  ],
  visualArts: [
    { name: "Bininta", description: "Traditional outrigger boat-building, often with carved prows.", artForm: "Maritime craft" },
    { name: "Pandaca", description: "Mat weaving from dried pandan with sturdy geometric patterns.", artForm: "Weaving" },
    { name: "Buli", description: "Beadwork decorating the edges of Laku Tepu tunics and headgear.", artForm: "Bead craft" },
  ],
};

// ---------------- KOLIBUGAN (Kalibugan) ----------------
const kolibugan: TribeContent = {
  population: "~50,000",
  location: "Zamboanga Peninsula (coastal)",
  overview:
    "An Islamized subgroup of the Subanen of the Zamboanga Peninsula. Their name means 'mixed' (Samal/Tausug), reflecting descent from intermarriage between Subanen and neighboring Moro groups. Mainly coastal farmers and fishers.",
  languageName: "Kolibugan (Western Subanon)",
  languageFamily: "Austronesian → Malayo-Polynesian → Philippine → Greater Central Philippine → Subanen",
  dialects: "None",
  writingSystem: "Jawi Script (historical) & Latin Alphabet (modern)",
  mutualIntelligibility: "Subanen languages, Sinama, Tausug (heavy loanwords)",
  greetings: baseGreetings([
    ["Hello", "Hello", D],
    ["Good morning", "Magandang umaga", D],
    ["Good noon", "Magandang tanghali", D],
    ["Good afternoon", "Magandang hapon", D],
    ["Good evening", "Magandang gabi", D],
    ["How are you?", "Kamusta ka?", D],
    ["I'm fine", "Mabuti naman", D],
    ["Thank you", "Salamat", D],
    ["Long time no see", "Matagal na tayong di nagkita", D],
    ["What's your name?", "Anong pangalan mo?", D],
    ["My name is…", "Ang pangalan ko ay si…", D],
    ["Goodbye", "Ba-bye", D],
  ]),
  cuisine: [
    { name: "Thimu", description: "Cone-shaped sticky-rice cake with coconut milk and sugar wrapped in medicinal dun geyk leaves.", type: "Snack", method: "Steaming" },
    { name: "Tsuman", description: "Rich delicacy cooked in coconut milk and wrapped in banana leaves.", type: "Snack / Dessert", method: "Steaming" },
    { name: "Panyalam", description: "Fried rice pancake from ground rice and brown sugar — a must-have at Islamic holidays and weddings.", type: "Dessert / Snack", method: "Deep frying" },
    { name: "Goat Tiyula Itum", description: "Tausug-origin black stew, often served at special celebrations.", type: "Meal", method: "Stewing" },
  ],
  literature: [
    { name: "Guman", description: "Epic chants/long narrative poems recounting heroic ancestral deeds — the most prestigious Subanen oral form.", type: "Epic oral tradition" },
    { name: "Ambahan", description: "Poetic verse, often sung or recited, expressing emotions and wisdom.", type: "Poetry" },
  ],
  music: [
    { name: "Kulintang", description: "Set of eight small gongs played at weddings and Kanduli rituals.", function: "Festive gatherings" },
    { name: "Durangan (Dabakan)", description: "Animal-skin drum that accompanies the Kulintang.", function: "Festive gatherings" },
    { name: "Gandingan", description: "Four large thin-rimmed 'talking gongs' that convey messages.", function: "Social celebrations, courtship, ceremonies" },
    { name: "Agung", description: "Large suspended gong giving deep resonance and rhythmic foundation.", function: "Social celebrations, courtship, ceremonies" },
  ],
  textiles: [
    { name: "Dlahu Dlai", description: "Traditional men's attire — simple and elegant with symbolic Eagle (leadership) and Shield (protection) motifs.", category: "attire" },
    { name: "Dlahu Dlibun", description: "Authentic women's attire with intricate cuts and designs honoring ancestral pride.", category: "attire" },
    { name: "Baru / Limbuton", description: "Tight long-sleeved blouse, typically black or white with S'tung embroidery and beads.", category: "attire" },
    { name: "Putung / Thulapuk", description: "Headpiece whose tied end signals status — right = married, left = royal lineage or authority.", category: "attire" },
    { name: "Salampe", description: "Sash draped over the shoulder to complete formal attire.", category: "attire" },
    { name: "Salwal / Khawes", description: "Men's loose trousers — short Binugis or wide-legged Kinantyo styles.", category: "attire" },
    { name: "Tapis / Gampik", description: "Women's wrap skirt worn below the knee for modesty (Gampik when not worn, Tapis when worn).", category: "attire" },
    { name: "Therung", description: "Women's head cover — practical for daily use, ceremonial during marriages and rituals.", category: "attire" },
    { name: "Tubao", description: "Multi-colored woven scarf worn by youth as a 'crown' or neckpiece marking the next culture-bearers.", category: "attire" },
    { name: "Pheleheb", description: "Decorative sash for tribal leaders with role-specific symbolic embroidery.", category: "attire" },
  ],
  dances: [
    { name: "Thalek", description: "Ritual communal dance with rhythmic stepping and hand movements.", function: "Social / ritual", music: "Gongs and drums" },
    { name: "Sohten", description: "Male war dance using dlasag (shields) and saliringan leaves to communicate with deities.", function: "Ceremonial / warrior dance", music: "Rapid drumming / gongs" },
    { name: "Dumadel", description: "Joyful rhythmic dance celebrating a bountiful harvest.", function: "Harvest celebration", music: "Kulintang" },
    { name: "Buklog", description: "Elaborate thanksgiving ritual featuring dance on a specialized high-set platform.", function: "Ritual", music: "Drum" },
    { name: "Sabay", description: "Dance of togetherness and courtship with the munsala (scarf/cloth) representing grace, hope and connection.", function: "Courtship", music: "Kulintangan and drum" },
  ],
  visualArts: [
    { name: "Pagaspas", description: "Hanging tassel worn by the Kolibugan and Subanen.", artForm: "Weaving" },
    { name: "Suba", description: "'River' — a recurring motif reflecting the rivers where the Subanen people thrive.", artForm: "Motif" },
  ],
};

export const tribeContent: Record<string, TribeContent> = {
  maranao,
  maguindanao,
  iranun,
  tausug,
  yakan,
  sama,
  badjao,
  "jamap-mapun": jamapMapun,
  kagan,
  sangil,
  kalibugan: kolibugan,
};

export const getTribeContent = (id: string | undefined): TribeContent | undefined =>
  id ? tribeContent[id] : undefined;

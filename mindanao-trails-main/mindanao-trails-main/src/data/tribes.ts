export type TribeGroup = "moro" | "lumad";

export interface Tribe {
  id: string;
  name: string;
  group: TribeGroup;
  cluster: string;
  notable: string; // tiny illustration label
  emoji: string;
}

export interface Cluster {
  id: string;
  name: string;
  group: TribeGroup;
  notable: string;
  emoji: string;
  tribes: Tribe[];
}

const t = (id: string, name: string, group: TribeGroup, cluster: string, notable: string, emoji: string): Tribe =>
  ({ id, name, group, cluster, notable, emoji });

export const moroClusters: Cluster[] = [
  {
    id: "danaw", name: "Danaw Cluster", group: "moro", notable: "Lake Lanao", emoji: "🏞️",
    tribes: [
      t("maranao", "Maranao", "moro", "Danaw", "Sarimanok", "🪶"),
      t("maguindanao", "Maguindanao", "moro", "Danaw", "Kulintang", "🥁"),
      t("iranun", "Iranun (Ilanun)", "moro", "Danaw", "Sea Vinta", "⛵"),
    ],
  },
  {
    id: "tausug", name: "Tausug Cluster", group: "moro", notable: "Pangalay Dance", emoji: "💃",
    tribes: [t("tausug", "Tausug", "moro", "Tausug", "Vinta Sails", "⛵")],
  },
  {
    id: "sama-bajaw", name: "Sama–Bajaw Cluster", group: "moro", notable: "Sea Nomads", emoji: "🌊",
    tribes: [
      t("sama", "Sama", "moro", "Sama–Bajaw", "Stilt Houses", "🏚️"),
      t("badjao", "Badjao (Sama Dilaut)", "moro", "Sama–Bajaw", "Houseboat", "⛵"),
      t("jamap-mapun", "Jamap Mapun", "moro", "Sama–Bajaw", "Pis Syabit", "🧵"),
      t("yakan", "Yakan", "moro", "Sama–Bajaw", "Tennun Weaving", "🧶"),
    ],
  },
  {
    id: "kalagan-moro", name: "Kalagan Cluster", group: "moro", notable: "Davao Gulf", emoji: "🌅",
    tribes: [t("kagan", "Kagan", "moro", "Kalagan", "Beadwork", "📿")],
  },
  {
    id: "sangir", name: "Sangir Cluster", group: "moro", notable: "Island Roots", emoji: "🏝️",
    tribes: [t("sangil", "Sangil", "moro", "Sangir", "Maritime Trade", "⚓")],
  },
  {
    id: "subanen-moro", name: "Subanen Cluster", group: "moro", notable: "River People", emoji: "🌊",
    tribes: [t("kalibugan", "Kalibugan", "moro", "Subanen", "Highland Living", "⛰️")],
  },
];

export const lumadClusters: Cluster[] = [
  {
    id: "manobo", name: "Manobo Family", group: "lumad", notable: "Largest Lumad group", emoji: "🔺",
    tribes: [
      t("higaonon", "Higaonon", "lumad", "Manobo", "Hinabol Cloth", "🧶"),
      t("bukidnon", "Bukidnon", "lumad", "Manobo", "Pinilian Weave", "🧵"),
      t("matigsalug", "Matigsalug", "lumad", "Manobo", "Beaded Crowns", "👑"),
      t("tigwahanon", "Tigwahanon", "lumad", "Manobo", "Forest Hunters", "🏹"),
      t("umayamnon", "Umayamnon", "lumad", "Manobo", "River Crafts", "🪵"),
      t("western-bukidnon", "Western Bukidnon Manobo", "lumad", "Manobo", "Mountain Songs", "🎶"),
      t("talaandig", "Talaandig", "lumad", "Manobo", "Soil Painting", "🎨"),
      t("banwaon", "Banwaon (Agusan Manobo)", "lumad", "Manobo", "Datu Tradition", "👑"),
      t("ata-manobo", "Ata Manobo", "lumad", "Manobo", "Highland Dances", "💃"),
      t("dulangan-manobo", "Dulangan Manobo", "lumad", "Manobo", "Bamboo Music", "🎋"),
      t("arumanen-manobo", "Arumanen Manobo", "lumad", "Manobo", "Epic Chants", "📜"),
      t("kamigin", "Kamigin", "lumad", "Manobo", "Volcanic Lore", "🌋"),
    ],
  },
  {
    id: "bagobo", name: "Bagobo Family", group: "lumad", notable: "Inabal Textile", emoji: "🧵",
    tribes: [
      t("bagobo-tagabawa", "Bagobo-Tagabawa", "lumad", "Bagobo", "Beaded Garments", "📿"),
      t("bagobo-klata", "Bagobo-Klata (Giangan)", "lumad", "Bagobo", "Brass Bells", "🔔"),
      t("bagobo-obo", "Bagobo-Obo", "lumad", "Bagobo", "Mt. Apo Guardians", "⛰️"),
    ],
  },
  {
    id: "mandaya", name: "Mandaya Family", group: "lumad", notable: "Dagmay Cloth", emoji: "🧶",
    tribes: [t("mandaya", "Mandaya", "lumad", "Mandaya", "Dagmay Weaving", "🧶")],
  },
  {
    id: "subanen", name: "Subanen Family", group: "lumad", notable: "Zamboanga Roots", emoji: "🌿",
    tribes: [t("subanon", "Subanon", "lumad", "Subanen", "Buklog Ritual", "🥁")],
  },
  {
    id: "bilic", name: "Bilic Group", group: "lumad", notable: "Lake Sebu", emoji: "🌅",
    tribes: [
      t("tboli", "T'boli (Tagabili)", "lumad", "Bilic", "T'nalak Cloth", "🧵"),
      t("blaan", "B'laan", "lumad", "Bilic", "Mabal Tabih", "🧶"),
      t("teduray", "Teduray", "lumad", "Bilic", "Bamboo Flute", "🎋"),
      t("lambangian", "Lambangian", "lumad", "Bilic", "Forest Songs", "🎶"),
    ],
  },
  {
    id: "negrito", name: "Negrito Group", group: "lumad", notable: "Indigenous Roots", emoji: "🏞️",
    tribes: [t("mamanwa", "Mamanwa", "lumad", "Negrito", "Pangapog Dance", "💃")],
  },
  {
    id: "kalagan-lumad", name: "Kalagan Cluster", group: "lumad", notable: "Davao South", emoji: "🌄",
    tribes: [t("tagakaulo", "Tagakaulo", "lumad", "Kalagan", "Tinalak Beads", "📿")],
  },
];

export const allClusters: Cluster[] = [...moroClusters, ...lumadClusters];
export const allTribes: Tribe[] = allClusters.flatMap((c) => c.tribes);

export const getTribe = (id: string) => allTribes.find((t) => t.id === id);
export const getCluster = (id: string) => allClusters.find((c) => c.id === id);

export const popularTribes: Tribe[] = [
  allTribes.find((x) => x.id === "maranao")!,
  allTribes.find((x) => x.id === "maguindanao")!,
  allTribes.find((x) => x.id === "tausug")!,
  allTribes.find((x) => x.id === "higaonon")!,
  allTribes.find((x) => x.id === "tboli")!,
];

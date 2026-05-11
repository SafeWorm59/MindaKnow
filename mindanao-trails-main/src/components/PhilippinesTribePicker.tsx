import { useMemo, useState } from "react";
import { Sheet, SheetContent, SheetHeader, SheetTitle, SheetDescription } from "@/components/ui/sheet";
import { Input } from "@/components/ui/input";
import { Button } from "@/components/ui/button";
import { Search, Shuffle, HelpCircle, Check } from "lucide-react";
import { cn } from "@/lib/utils";
import luzonImg from "@/assets/ph-luzon.png";
import visayasImg from "@/assets/ph-visayas.png";
import mindanaoImg from "@/assets/ph-mindanao.png";

type RegionId = "luzon" | "visayas" | "mindanao";

interface RegionDef {
  id: RegionId;
  name: string;
  tagline: string;
  img: string;
  tint: string;
  tribes: { name: string; sub?: string }[];
}

const LUZON: RegionDef = {
  id: "luzon",
  name: "Luzon",
  tagline: "Northern Highlands & Lowlands",
  img: luzonImg,
  tint: "hsl(var(--jalapeno))",
  tribes: [
    { name: "Tagalog" }, { name: "Kapampangan" }, { name: "Sambal" },
    { name: "Ibanag" }, { name: "Itawes" }, { name: "Gaddang" },
    { name: "Ifugao" }, { name: "Kalinga" }, { name: "Ibaloi" },
    { name: "Bontoc" }, { name: "Kankanaey" }, { name: "Isnag" },
    { name: "Dumagat / Agta", sub: "Negrito" },
  ],
};

const VISAYAS: RegionDef = {
  id: "visayas",
  name: "Visayas",
  tagline: "Central Island Cluster",
  img: visayasImg,
  tint: "hsl(var(--cerulean))",
  tribes: [
    { name: "Cebuano" }, { name: "Hiligaynon", sub: "Ilonggo" },
    { name: "Waray" }, { name: "Karay-a" }, { name: "Aklanon" },
    { name: "Kinaray-a" }, { name: "Ati", sub: "Negrito" },
  ],
};

const MINDANAO: RegionDef = {
  id: "mindanao",
  name: "Mindanao",
  tagline: "Moro & Lumad Heartland",
  img: mindanaoImg,
  tint: "hsl(var(--primary))",
  tribes: [
    { name: "Maranao", sub: "Moro" }, { name: "Maguindanao", sub: "Moro" },
    { name: "Iranun", sub: "Moro" }, { name: "Tausug", sub: "Moro" },
    { name: "Sama", sub: "Moro" }, { name: "Badjao", sub: "Sama Dilaut" },
    { name: "Yakan", sub: "Moro" }, { name: "Jama Mapun", sub: "Moro" },
    { name: "Kagan", sub: "Moro" }, { name: "Sangil", sub: "Moro" },
    { name: "Kalibugan", sub: "Moro" },
    { name: "Higaonon", sub: "Lumad" }, { name: "Bukidnon", sub: "Lumad" },
    { name: "Matigsalug", sub: "Lumad" }, { name: "Tigwahanon", sub: "Lumad" },
    { name: "Umayamnon", sub: "Lumad" }, { name: "W. Bukidnon Manobo", sub: "Lumad" },
    { name: "Talaandig", sub: "Lumad" }, { name: "Banwaon", sub: "Agusan Manobo" },
    { name: "Ata Manobo", sub: "Lumad" }, { name: "Dulangan Manobo", sub: "Lumad" },
    { name: "Arumanen Manobo", sub: "Lumad" }, { name: "Kamigin", sub: "Lumad" },
    { name: "Bagobo-Tagabawa", sub: "Lumad" }, { name: "Bagobo-Klata", sub: "Giangan" },
    { name: "Bagobo-Obo", sub: "Lumad" }, { name: "Mandaya", sub: "Lumad" },
    { name: "Subanon", sub: "Lumad" }, { name: "T'boli", sub: "Tagabili" },
    { name: "B'laan", sub: "Lumad" }, { name: "Teduray", sub: "Lumad" },
    { name: "Lambangian", sub: "Lumad" }, { name: "Mamanwa", sub: "Lumad" },
    { name: "Tagakaulo", sub: "Lumad" },
  ],
};

const REGIONS: RegionDef[] = [LUZON, VISAYAS, MINDANAO];

interface Props {
  selected: string;
  onSelect: (tribe: string) => void;
}

export const PhilippinesTribePicker = ({ selected, onSelect }: Props) => {
  const [region, setRegion] = useState<RegionDef | null>(null);
  const [hover, setHover] = useState<RegionId | null>(null);
  const [query, setQuery] = useState("");

  const filtered = useMemo(() => {
    if (!region) return [];
    const q = query.trim().toLowerCase();
    if (!q) return region.tribes;
    return region.tribes.filter((t) =>
      t.name.toLowerCase().includes(q) || (t.sub?.toLowerCase().includes(q) ?? false)
    );
  }, [region, query]);

  const pickRandom = () => {
    const all = REGIONS.flatMap((r) => r.tribes);
    const t = all[Math.floor(Math.random() * all.length)];
    onSelect(t.name);
  };

  const dontKnow = () => onSelect("Unsure — Explorer");

  return (
    <div className="space-y-3">
      {/* Map - clickable region images arranged like the Philippines */}
      <div className="relative rounded-2xl bg-gradient-to-b from-cerulean/10 via-tan to-tan-deep border-2 border-border overflow-hidden shadow-card p-3">
        <div className="absolute top-2 left-3 z-10 text-[10px] font-extrabold uppercase tracking-widest text-muted-foreground">
          Tap an island group
        </div>
        <div className="relative h-[360px] mt-4">
          {/* Luzon - top */}
          <button
            type="button"
            onClick={() => { setRegion(LUZON); setQuery(""); }}
            onMouseEnter={() => setHover("luzon")}
            onMouseLeave={() => setHover(null)}
            className="absolute top-0 left-1/2 -translate-x-[55%] w-[42%] h-[55%] group focus:outline-none"
            aria-label="Select Luzon"
          >
            <img
              src={luzonImg}
              alt="Luzon"
              className={cn(
                "w-full h-full object-contain transition-all duration-300 drop-shadow-md",
                hover === "luzon" ? "scale-110 brightness-110" : "group-hover:scale-105"
              )}
            />
            <span className="absolute bottom-0 left-1/2 -translate-x-1/2 px-2 py-0.5 rounded-md bg-jalapeno text-primary-foreground text-[10px] font-extrabold uppercase tracking-wider shadow-soft">
              Luzon
            </span>
          </button>

          {/* Visayas - middle right */}
          <button
            type="button"
            onClick={() => { setRegion(VISAYAS); setQuery(""); }}
            onMouseEnter={() => setHover("visayas")}
            onMouseLeave={() => setHover(null)}
            className="absolute top-[42%] right-[2%] w-[44%] h-[34%] group focus:outline-none"
            aria-label="Select Visayas"
          >
            <img
              src={visayasImg}
              alt="Visayas"
              className={cn(
                "w-full h-full object-contain transition-all duration-300 drop-shadow-md",
                hover === "visayas" ? "scale-110 brightness-110" : "group-hover:scale-105"
              )}
            />
            <span className="absolute bottom-0 left-1/2 -translate-x-1/2 px-2 py-0.5 rounded-md bg-cerulean text-cerulean-foreground text-[10px] font-extrabold uppercase tracking-wider shadow-soft">
              Visayas
            </span>
          </button>

          {/* Mindanao - bottom */}
          <button
            type="button"
            onClick={() => { setRegion(MINDANAO); setQuery(""); }}
            onMouseEnter={() => setHover("mindanao")}
            onMouseLeave={() => setHover(null)}
            className="absolute bottom-0 left-0 w-[70%] h-[42%] group focus:outline-none"
            aria-label="Select Mindanao"
          >
            <img
              src={mindanaoImg}
              alt="Mindanao"
              className={cn(
                "w-full h-full object-contain transition-all duration-300 drop-shadow-md",
                hover === "mindanao" ? "scale-110 brightness-110" : "group-hover:scale-105"
              )}
            />
            <span className="absolute bottom-1 left-1/2 -translate-x-1/2 px-2 py-0.5 rounded-md bg-primary text-primary-foreground text-[10px] font-extrabold uppercase tracking-wider shadow-soft">
              Mindanao
            </span>
          </button>
        </div>
      </div>

      {/* Selected tribe pill */}
      {selected && (
        <div className="flex items-center gap-2 rounded-xl border-2 border-primary/40 bg-primary/5 px-3 py-2">
          <Check className="h-4 w-4 text-primary" />
          <span className="text-xs font-extrabold uppercase tracking-wider text-muted-foreground">Selected:</span>
          <span className="font-display text-sm font-extrabold text-primary truncate">{selected}</span>
        </div>
      )}

      {/* Quick actions */}
      <div className="grid grid-cols-2 gap-2">
        <Button type="button" variant="outline" onClick={pickRandom} className="h-10 rounded-xl border-2 font-extrabold text-xs">
          <Shuffle className="h-3.5 w-3.5 mr-1.5" /> Surprise me
        </Button>
        <Button type="button" variant="outline" onClick={dontKnow} className="h-10 rounded-xl border-2 font-extrabold text-xs">
          <HelpCircle className="h-3.5 w-3.5 mr-1.5" /> I don't know
        </Button>
      </div>

      {/* Bottom Sheet */}
      <Sheet open={!!region} onOpenChange={(v) => !v && setRegion(null)}>
        <SheetContent side="bottom" className="rounded-t-3xl border-t-2 border-primary/30 max-h-[80vh] overflow-y-auto">
          <SheetHeader className="text-left">
            <div className="flex items-center gap-3">
              <div
                className="h-10 w-10 rounded-xl shadow-tribal"
                style={{ background: region?.tint }}
              />
              <div>
                <SheetTitle className="font-display text-xl font-extrabold">
                  {region?.name}
                </SheetTitle>
                <SheetDescription className="font-semibold text-xs">
                  {region?.tagline} · {region?.tribes.length} tribes
                </SheetDescription>
              </div>
            </div>
          </SheetHeader>

          <div className="mt-3 relative">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 h-4 w-4 text-muted-foreground" />
            <Input
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Search tribe…"
              className="h-11 pl-9 rounded-xl border-2 font-semibold"
            />
          </div>

          <div className="mt-4 grid grid-cols-2 gap-2 pb-4">
            {filtered.map((t) => {
              const active = selected === t.name;
              return (
                <button
                  key={t.name}
                  type="button"
                  onClick={() => { onSelect(t.name); setRegion(null); }}
                  className={cn(
                    "rounded-xl border-2 px-3 py-3 text-left transition-smooth",
                    active
                      ? "border-primary bg-primary text-primary-foreground shadow-tribal scale-[1.02]"
                      : "border-border bg-card hover:border-primary hover:scale-[1.01]"
                  )}
                >
                  <div className="font-display text-sm font-extrabold truncate">{t.name}</div>
                  {t.sub && (
                    <div className={cn("text-[10px] font-bold uppercase tracking-wider mt-0.5", active ? "opacity-90" : "text-muted-foreground")}>
                      {t.sub}
                    </div>
                  )}
                </button>
              );
            })}
            {filtered.length === 0 && (
              <div className="col-span-2 text-center text-xs font-semibold text-muted-foreground py-6">
                No tribes match "{query}"
              </div>
            )}
          </div>
        </SheetContent>
      </Sheet>
    </div>
  );
};

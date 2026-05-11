import { useEffect, useState } from "react";
import { useParams } from "react-router-dom";
import { AppShell } from "@/components/AppShell";
import { getTribe } from "@/data/tribes";
import { getTribeContent, type CuisineItem, type DanceItem, type LiteratureItem, type MusicItem, type TextileItem, type VisualArtItem } from "@/data/tribeContent";
import { Card } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from "@/components/ui/table";
import {
  Heart, MapPin, Users, BookOpenText, Languages, Utensils, Music, Shirt,
  Sparkles, Palette, Volume2, GitCompareArrows,
} from "lucide-react";
import { loadUser, recordVisit, toggleFavorite } from "@/data/userStore";
import { cn } from "@/lib/utils";
import { toast } from "sonner";
import { CompareDialog } from "@/components/CompareDialog";

type Accent = "primary" | "jalapeno" | "gold" | "cerulean" | "lumad";

const Section = ({ icon: Icon, title, accent = "primary", children, count }: any) => (
  <Card className="overflow-hidden rounded-3xl border-2 border-border bg-card shadow-card">
    <div className={cn(
      "flex items-center justify-between gap-2 px-5 py-3 text-primary-foreground",
      accent === "primary" && "bg-gradient-maroon",
      accent === "jalapeno" && "bg-gradient-jalapeno",
      accent === "gold" && "bg-gradient-gold text-gold-foreground",
      accent === "cerulean" && "bg-cerulean text-cerulean-foreground",
      accent === "lumad" && "bg-gradient-lumad",
    )}>
      <div className="flex items-center gap-2">
        <Icon className="h-5 w-5" strokeWidth={2.6} />
        <h3 className="font-display text-base font-extrabold tracking-tight">{title}</h3>
      </div>
      {typeof count === "number" && (
        <span className="rounded-full bg-white/20 px-2 py-0.5 text-[11px] font-extrabold backdrop-blur">
          {count}
        </span>
      )}
    </div>
    <div className="p-5 space-y-3">{children}</div>
  </Card>
);

const Field = ({ label, value }: { label: string; value?: string }) => (
  <div className="flex items-start justify-between gap-3 border-b border-dashed border-border pb-2 last:border-0 last:pb-0">
    <span className="text-xs font-bold uppercase tracking-wider text-muted-foreground">{label}</span>
    <span className="text-sm font-semibold text-foreground text-right max-w-[60%]">
      {value || <span className="italic text-muted-foreground/70">—</span>}
    </span>
  </div>
);

const ItemCard = ({ name, description, chips }: { name: string; description: string; chips?: Array<{ label: string; tone?: "primary" | "jalapeno" | "gold" | "cerulean" | "muted" }> }) => (
  <div className="rounded-2xl border border-border bg-muted/30 p-3.5 transition-smooth hover:bg-muted/50">
    <div className="flex items-start justify-between gap-3 mb-1.5">
      <h4 className="font-display text-sm font-extrabold text-foreground leading-tight">{name}</h4>
    </div>
    <p className="text-xs leading-relaxed text-muted-foreground">{description}</p>
    {chips && chips.length > 0 && (
      <div className="mt-2 flex flex-wrap gap-1.5">
        {chips.map((c, i) => (
          <Badge
            key={i}
            variant="outline"
            className={cn(
              "text-[10px] font-extrabold uppercase tracking-wider border-2",
              c.tone === "primary" && "border-primary/40 bg-primary/10 text-primary",
              c.tone === "jalapeno" && "border-jalapeno/40 bg-jalapeno/10 text-jalapeno",
              c.tone === "gold" && "border-gold/50 bg-gold/15 text-gold-foreground",
              c.tone === "cerulean" && "border-cerulean/40 bg-cerulean/10 text-cerulean",
              (!c.tone || c.tone === "muted") && "border-border bg-background text-muted-foreground",
            )}
          >
            {c.label}
          </Badge>
        ))}
      </div>
    )}
  </div>
);

const EmptyHint = ({ text = "Coming soon" }: { text?: string }) => (
  <div className="rounded-2xl border-2 border-dashed border-border bg-muted/20 p-4 text-center">
    <p className="text-xs italic text-muted-foreground">{text}</p>
  </div>
);

const TribeDetail = () => {
  const { id } = useParams<{ id: string }>();
  const tribe = id ? getTribe(id) : undefined;
  const content = id ? getTribeContent(id) : undefined;
  const [fav, setFav] = useState(false);
  const [compareOpen, setCompareOpen] = useState(false);

  useEffect(() => {
    if (!tribe) return;
    recordVisit(tribe.id, tribe.cluster, tribe.group);
    setFav(loadUser().favorites.includes(tribe.id));
  }, [tribe]);

  if (!tribe) {
    return (
      <AppShell title="Not found" showBack>
        <div className="p-6 text-center text-muted-foreground">Tribe not found.</div>
      </AppShell>
    );
  }

  const isMoro = tribe.group === "moro";
  const accentMain: Accent = isMoro ? "jalapeno" : "lumad";

  const playAudio = () => {
    const u = loadUser();
    u.audioPlays += 1;
    localStorage.setItem("mindaknow.user.v1", JSON.stringify(u));
    toast("🔊 Audio coming soon", { description: "Pronunciation will play here." });
  };

  // Fallbacks if content not yet defined for this tribe
  const greetings = content?.greetings ?? [];
  const cuisine = content?.cuisine ?? [];
  const literature = content?.literature ?? [];
  const music = content?.music ?? [];
  const textiles = (content?.textiles ?? []).filter((t) => t.category === "textile");
  const attire = (content?.textiles ?? []).filter((t) => t.category === "attire");
  const dances = content?.dances ?? [];
  const visualArts = content?.visualArts ?? [];

  return (
    <AppShell
      title={tribe.name}
      variant={isMoro ? "jalapeno" : "lumad"}
      pattern={isMoro ? "floral" : "diamonds"}
      showBack
    >
      <div className="px-5 pt-5 space-y-5 animate-fade-in">
        {/* Header card */}
        <Card className={cn(
          "relative overflow-hidden rounded-3xl border-0 p-5 text-primary-foreground shadow-tribal",
          isMoro ? "bg-gradient-jalapeno" : "bg-gradient-lumad"
        )}>
          <div className={cn("absolute inset-0", isMoro ? "pattern-floral" : "pattern-diamonds")} />
          <div className="relative z-10 space-y-3">
            <div className="flex items-start justify-between">
              <div>
                <p className="text-[11px] font-extrabold uppercase tracking-widest opacity-80">{tribe.cluster} Cluster</p>
                <h2 className="font-display text-3xl font-extrabold mt-0.5">{tribe.name}</h2>
              </div>
              <div className="flex items-center gap-2">
                <button
                  onClick={() => setCompareOpen(true)}
                  className="flex items-center gap-1.5 rounded-full bg-white/20 px-3 py-2 backdrop-blur transition-smooth hover:scale-105 hover:bg-white/30"
                  aria-label="Compare"
                >
                  <GitCompareArrows className="h-4 w-4" strokeWidth={2.6} />
                  <span className="text-xs font-extrabold uppercase tracking-wider">Compare</span>
                </button>
                <button
                  onClick={() => { const newF = toggleFavorite(tribe.id); setFav(newF); toast(newF ? "Added to favorites" : "Removed from favorites"); }}
                  className="rounded-full bg-white/15 p-2.5 backdrop-blur transition-smooth hover:scale-110"
                  aria-label="Favorite"
                >
                  <Heart className={cn("h-5 w-5", fav && "fill-gold text-gold")} strokeWidth={2.4} />
                </button>
              </div>
            </div>
            <div className="grid grid-cols-2 gap-2">
              <div className="rounded-xl bg-white/15 px-3 py-2 backdrop-blur">
                <p className="text-[10px] font-bold uppercase opacity-80">Classification</p>
                <p className="text-sm font-extrabold capitalize">{tribe.group}</p>
              </div>
              <div className="rounded-xl bg-white/15 px-3 py-2 backdrop-blur">
                <p className="text-[10px] font-bold uppercase opacity-80">Population</p>
                <p className="text-sm font-extrabold">{content?.population ?? "—"}</p>
              </div>
              <div className="col-span-2 rounded-xl bg-white/15 px-3 py-2 backdrop-blur">
                <p className="text-[10px] font-bold uppercase opacity-80">Location</p>
                <p className="text-sm font-extrabold">{content?.location ?? "—"}</p>
              </div>
            </div>
            <div className="rounded-xl bg-white/10 px-3 py-2 backdrop-blur">
              <p className="text-[10px] font-bold uppercase opacity-80 mb-1">Overview</p>
              <p className="text-xs leading-relaxed opacity-95">{content?.overview ?? "—"}</p>
            </div>
          </div>
        </Card>

        {/* Map */}
        <Card className="overflow-hidden rounded-3xl border-2 border-border shadow-card">
          <div className="flex items-center gap-2 bg-cerulean px-5 py-3 text-cerulean-foreground">
            <MapPin className="h-5 w-5" strokeWidth={2.6} />
            <h3 className="font-display text-base font-extrabold">Location Map</h3>
          </div>
          <div className="relative aspect-[4/3] bg-gradient-to-br from-cerulean/20 to-jalapeno/20 flex items-center justify-center">
            <div className="absolute inset-0 pattern-diamonds opacity-30" />
            <div className="relative text-center text-muted-foreground">
              <MapPin className="mx-auto h-10 w-10 mb-2 text-cerulean" />
              <p className="text-sm font-bold">Draggable map preview</p>
              <p className="text-xs">Map integration placeholder</p>
            </div>
          </div>
        </Card>

        {/* Language */}
        <Section icon={Languages} title="Language" accent={accentMain}>
          <Field label="Language Name" value={content?.languageName} />
          <Field label="Language Family" value={content?.languageFamily} />
          <Field label="Dialects" value={content?.dialects} />
          <Field label="Writing System" value={content?.writingSystem} />
          <Field label="Mutual Intelligibility" value={content?.mutualIntelligibility} />
        </Section>

        {/* Greetings table */}
        <Section icon={Volume2} title="Greetings & Phrases" accent="cerulean" count={greetings.length || undefined}>
          {greetings.length === 0 ? <EmptyHint /> : (
            <div className="overflow-x-auto -mx-5">
              <Table className="text-xs">
                <TableHeader>
                  <TableRow className="bg-muted/60">
                    <TableHead className="font-extrabold uppercase text-[10px] tracking-wider">English</TableHead>
                    <TableHead className="font-extrabold uppercase text-[10px] tracking-wider">Tagalog</TableHead>
                    <TableHead className="font-extrabold uppercase text-[10px] tracking-wider">{tribe.name}</TableHead>
                    <TableHead className="w-8" />
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {greetings.map((g) => (
                    <TableRow key={g.english} className="border-b border-dashed">
                      <TableCell className="font-bold py-2">{g.english}</TableCell>
                      <TableCell className="text-muted-foreground py-2">{g.tagalog}</TableCell>
                      <TableCell className={cn("py-2 font-semibold", g.native === "—" ? "text-muted-foreground/60" : "text-foreground")}>{g.native}</TableCell>
                      <TableCell className="py-2">
                        <button onClick={playAudio} className="rounded-full bg-primary/10 p-1.5 hover:bg-primary/20 transition-smooth">
                          <Volume2 className="h-3.5 w-3.5 text-primary" />
                        </button>
                      </TableCell>
                    </TableRow>
                  ))}
                </TableBody>
              </Table>
            </div>
          )}
        </Section>

        {/* Cuisine */}
        <Section icon={Utensils} title="Cuisine" accent="gold" count={cuisine.length || undefined}>
          {cuisine.length === 0 ? <EmptyHint /> : cuisine.map((c: CuisineItem) => (
            <ItemCard
              key={c.name}
              name={c.name}
              description={c.description}
              chips={[
                ...(c.type ? [{ label: c.type, tone: "gold" as const }] : []),
                ...(c.method ? [{ label: c.method, tone: "muted" as const }] : []),
              ]}
            />
          ))}
        </Section>

        {/* Literature */}
        <Section icon={BookOpenText} title="Literature" accent={isMoro ? "jalapeno" : "lumad"} count={literature.length || undefined}>
          {literature.length === 0 ? <EmptyHint /> : literature.map((l: LiteratureItem) => (
            <ItemCard key={l.name} name={l.name} description={l.description}
              chips={l.type ? [{ label: l.type, tone: "jalapeno" }] : []} />
          ))}
        </Section>

        {/* Music */}
        <Section icon={Music} title="Music" accent="primary" count={music.length || undefined}>
          {music.length === 0 ? <EmptyHint /> : music.map((m: MusicItem) => (
            <ItemCard key={m.name} name={m.name} description={m.description}
              chips={m.function ? [{ label: m.function, tone: "primary" }] : []} />
          ))}
        </Section>

        {/* Textile */}
        <Section icon={Shirt} title="Textile Arts" accent="gold" count={textiles.length || undefined}>
          {textiles.length === 0 ? <EmptyHint /> : textiles.map((t: TextileItem) => (
            <ItemCard key={t.name} name={t.name} description={t.description}
              chips={[{ label: "Textile", tone: "gold" }]} />
          ))}
        </Section>

        {/* Attire */}
        <Section icon={Shirt} title="Traditional Attire" accent="primary" count={attire.length || undefined}>
          {attire.length === 0 ? <EmptyHint /> : attire.map((t: TextileItem) => (
            <ItemCard key={t.name} name={t.name} description={t.description}
              chips={[{ label: "Attire", tone: "primary" }]} />
          ))}
        </Section>

        {/* Dance */}
        <Section icon={Sparkles} title="Dance" accent={isMoro ? "cerulean" : "lumad"} count={dances.length || undefined}>
          {dances.length === 0 ? <EmptyHint /> : dances.map((d: DanceItem) => (
            <ItemCard
              key={d.name}
              name={d.name}
              description={d.description}
              chips={[
                ...(d.function ? [{ label: d.function, tone: "cerulean" as const }] : []),
                ...(d.music ? [{ label: `🎵 ${d.music}`, tone: "muted" as const }] : []),
              ]}
            />
          ))}
        </Section>

        {/* Visual Arts */}
        <Section icon={Palette} title="Visual Arts" accent="primary" count={visualArts.length || undefined}>
          {visualArts.length === 0 ? <EmptyHint /> : visualArts.map((v: VisualArtItem) => (
            <ItemCard key={v.name} name={v.name} description={v.description}
              chips={v.artForm ? [{ label: v.artForm, tone: "jalapeno" }] : []} />
          ))}
        </Section>

        <div className="flex items-center gap-2 justify-center text-xs text-muted-foreground py-3">
          <Users className="h-4 w-4" /> {content ? "Cultural data verified" : "Cultural data coming soon"}
        </div>
      </div>
      <CompareDialog
        open={compareOpen}
        onOpenChange={setCompareOpen}
        baseTribe={tribe}
        variant={isMoro ? "jalapeno" : "lumad"}
      />
    </AppShell>
  );
};

export default TribeDetail;

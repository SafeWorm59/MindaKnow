import { useMemo, useState } from "react";
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogDescription } from "@/components/ui/dialog";
import { Button } from "@/components/ui/button";
import { Checkbox } from "@/components/ui/checkbox";
import { Badge } from "@/components/ui/badge";
import { ScrollArea } from "@/components/ui/scroll-area";
import { allTribes, type Tribe } from "@/data/tribes";
import { getTribeContent, type TribeContent } from "@/data/tribeContent";
import { cn } from "@/lib/utils";
import {
  ArrowLeft, ArrowRight, BookOpenText, Check, GitCompareArrows, Languages,
  MapPin, Music, Palette, Shirt, Sparkles, Users, Utensils, Volume2,
} from "lucide-react";

interface CompareDialogProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  baseTribe: Tribe;
  variant: "jalapeno" | "lumad";
}

type AspectKey =
  | "general" | "location" | "language" | "greetings"
  | "cuisine" | "literature" | "music" | "textiles" | "attire" | "dances" | "visualArts";

const ASPECTS: Array<{ key: AspectKey; label: string; icon: any }> = [
  { key: "general", label: "General Info", icon: Users },
  { key: "location", label: "Location", icon: MapPin },
  { key: "language", label: "Language", icon: Languages },
  { key: "greetings", label: "Greetings & Phrases", icon: Volume2 },
  { key: "cuisine", label: "Cuisine", icon: Utensils },
  { key: "literature", label: "Literature", icon: BookOpenText },
  { key: "music", label: "Music", icon: Music },
  { key: "textiles", label: "Textile Arts", icon: Shirt },
  { key: "attire", label: "Traditional Attire", icon: Shirt },
  { key: "dances", label: "Dance", icon: Sparkles },
  { key: "visualArts", label: "Visual Arts", icon: Palette },
];

type Step = "aspects" | "tribe" | "result";

const Cell = ({ children, accent }: { children: React.ReactNode; accent: string }) => (
  <div className={cn("rounded-xl p-3 text-xs leading-relaxed", accent)}>{children}</div>
);

const renderList = <T,>(items: T[] | undefined, render: (item: T) => React.ReactNode) => {
  if (!items || items.length === 0)
    return <span className="italic text-muted-foreground/70">— No data</span>;
  return <ul className="space-y-1.5">{items.map((it, i) => <li key={i}>{render(it)}</li>)}</ul>;
};

const aspectRows = (
  aspect: AspectKey,
  tribe: Tribe,
  c: TribeContent | undefined,
): { label: string; value: React.ReactNode }[] => {
  switch (aspect) {
    case "general":
      return [
        { label: "Tribe", value: <span className="font-extrabold">{tribe.name}</span> },
        { label: "Classification", value: <span className="capitalize">{tribe.group}</span> },
        { label: "Cluster", value: tribe.cluster },
        { label: "Population", value: c?.population ?? "—" },
        { label: "Overview", value: c?.overview ?? "—" },
      ];
    case "location":
      return [{ label: "Ancestral Domain", value: c?.location ?? "—" }];
    case "language":
      return [
        { label: "Language", value: c?.languageName ?? "—" },
        { label: "Family", value: c?.languageFamily ?? "—" },
        { label: "Dialects", value: c?.dialects ?? "—" },
        { label: "Writing System", value: c?.writingSystem ?? "—" },
        { label: "Mutual Intelligibility", value: c?.mutualIntelligibility ?? "—" },
      ];
    case "greetings":
      return [{
        label: "Phrases",
        value: renderList(c?.greetings, (g) => (
          <div><b>{g.english}</b> → <span className={g.native === "—" ? "text-muted-foreground/60" : ""}>{g.native}</span></div>
        )),
      }];
    case "cuisine":
      return [{
        label: "Dishes",
        value: renderList(c?.cuisine, (i) => (
          <div><b>{i.name}</b>{i.type && <span className="text-muted-foreground"> · {i.type}</span>}</div>
        )),
      }];
    case "literature":
      return [{
        label: "Works",
        value: renderList(c?.literature, (i) => (
          <div><b>{i.name}</b>{i.type && <span className="text-muted-foreground"> · {i.type}</span>}</div>
        )),
      }];
    case "music":
      return [{
        label: "Instruments / Forms",
        value: renderList(c?.music, (i) => (
          <div><b>{i.name}</b>{i.function && <span className="text-muted-foreground"> · {i.function}</span>}</div>
        )),
      }];
    case "textiles":
      return [{
        label: "Textiles",
        value: renderList(c?.textiles?.filter((t) => t.category === "textile"), (i) => (
          <div><b>{i.name}</b></div>
        )),
      }];
    case "attire":
      return [{
        label: "Attire",
        value: renderList(c?.textiles?.filter((t) => t.category === "attire"), (i) => (
          <div><b>{i.name}</b></div>
        )),
      }];
    case "dances":
      return [{
        label: "Dances",
        value: renderList(c?.dances, (i) => (
          <div><b>{i.name}</b>{i.function && <span className="text-muted-foreground"> · {i.function}</span>}</div>
        )),
      }];
    case "visualArts":
      return [{
        label: "Visual Arts",
        value: renderList(c?.visualArts, (i) => (
          <div><b>{i.name}</b>{i.artForm && <span className="text-muted-foreground"> · {i.artForm}</span>}</div>
        )),
      }];
  }
};

export const CompareDialog = ({ open, onOpenChange, baseTribe, variant }: CompareDialogProps) => {
  const [step, setStep] = useState<Step>("aspects");
  const [selected, setSelected] = useState<Set<AspectKey>>(new Set(["general", "language"]));
  const [otherId, setOtherId] = useState<string | null>(null);
  const [search, setSearch] = useState("");

  const reset = () => {
    setStep("aspects");
    setSelected(new Set(["general", "language"]));
    setOtherId(null);
    setSearch("");
  };

  const handleOpenChange = (o: boolean) => {
    if (!o) reset();
    onOpenChange(o);
  };

  const otherTribe = otherId ? allTribes.find((t) => t.id === otherId) : undefined;
  const baseContent = useMemo(() => getTribeContent(baseTribe.id), [baseTribe.id]);
  const otherContent = useMemo(() => (otherTribe ? getTribeContent(otherTribe.id) : undefined), [otherTribe]);

  const candidateTribes = allTribes
    .filter((t) => t.id !== baseTribe.id)
    .filter((t) => t.name.toLowerCase().includes(search.toLowerCase()) || t.cluster.toLowerCase().includes(search.toLowerCase()));

  const toggleAspect = (k: AspectKey) => {
    const next = new Set(selected);
    next.has(k) ? next.delete(k) : next.add(k);
    setSelected(next);
  };

  const accentHeader =
    variant === "jalapeno" ? "bg-gradient-jalapeno text-primary-foreground" : "bg-gradient-lumad text-primary-foreground";
  const baseAccent = variant === "jalapeno" ? "bg-jalapeno/10 border border-jalapeno/30" : "bg-primary/10 border border-primary/30";
  const otherAccent = "bg-gold/15 border border-gold/40";

  return (
    <Dialog open={open} onOpenChange={handleOpenChange}>
      <DialogContent className="max-w-2xl p-0 overflow-hidden rounded-3xl border-2">
        <div className={cn("px-5 py-4 relative", accentHeader)}>
          <div className={cn("absolute inset-0 opacity-30", variant === "jalapeno" ? "pattern-floral" : "pattern-diamonds")} />
          <DialogHeader className="relative z-10">
            <DialogTitle className="flex items-center gap-2 font-display text-xl font-extrabold">
              <GitCompareArrows className="h-5 w-5" /> Compare Tribes
            </DialogTitle>
            <DialogDescription className="text-primary-foreground/85 text-xs font-semibold">
              {step === "aspects" && "Step 1 of 3 — Choose aspects to compare"}
              {step === "tribe" && "Step 2 of 3 — Pick another tribe"}
              {step === "result" && `Comparing ${baseTribe.name} vs ${otherTribe?.name ?? ""}`}
            </DialogDescription>
          </DialogHeader>
        </div>

        {/* Body */}
        <div className="max-h-[60vh] overflow-hidden flex flex-col">
          {step === "aspects" && (
            <ScrollArea className="px-5 py-4">
              <div className="grid grid-cols-2 gap-2">
                {ASPECTS.map(({ key, label, icon: Icon }) => {
                  const active = selected.has(key);
                  return (
                    <button
                      key={key}
                      onClick={() => toggleAspect(key)}
                      className={cn(
                        "flex items-center gap-2.5 rounded-xl border-2 p-3 text-left transition-smooth",
                        active ? "border-primary bg-primary/10" : "border-border bg-card hover:bg-muted/50",
                      )}
                    >
                      <Checkbox checked={active} className="pointer-events-none" />
                      <Icon className={cn("h-4 w-4 shrink-0", active ? "text-primary" : "text-muted-foreground")} />
                      <span className="text-xs font-extrabold uppercase tracking-wide">{label}</span>
                    </button>
                  );
                })}
              </div>
            </ScrollArea>
          )}

          {step === "tribe" && (
            <div className="flex flex-col">
              <div className="px-5 py-3 border-b">
                <input
                  value={search}
                  onChange={(e) => setSearch(e.target.value)}
                  placeholder="Search tribe or cluster..."
                  className="w-full rounded-xl border-2 border-border bg-background px-3 py-2 text-sm font-semibold focus:outline-none focus:border-primary"
                />
              </div>
              <ScrollArea className="px-5 py-3 max-h-[40vh]">
                <div className="space-y-1.5">
                  {candidateTribes.map((t) => (
                    <button
                      key={t.id}
                      onClick={() => setOtherId(t.id)}
                      className={cn(
                        "w-full flex items-center gap-3 rounded-xl border-2 p-3 text-left transition-smooth",
                        otherId === t.id ? "border-primary bg-primary/10" : "border-border bg-card hover:bg-muted/50",
                      )}
                    >
                      <span className="text-2xl">{t.emoji}</span>
                      <div className="flex-1 min-w-0">
                        <div className="font-display text-sm font-extrabold truncate">{t.name}</div>
                        <div className="text-[11px] text-muted-foreground font-semibold uppercase tracking-wider">{t.cluster} · {t.group}</div>
                      </div>
                      {otherId === t.id && <Check className="h-4 w-4 text-primary" />}
                    </button>
                  ))}
                </div>
              </ScrollArea>
            </div>
          )}

          {step === "result" && otherTribe && (
            <ScrollArea className="px-5 py-4">
              <div className="space-y-4">
                {/* Header row */}
                <div className="grid grid-cols-[110px_1fr_1fr] gap-2 items-stretch sticky top-0 bg-background z-10 pb-2">
                  <div />
                  <div className={cn("rounded-xl p-2 text-center", baseAccent)}>
                    <div className="text-lg">{baseTribe.emoji}</div>
                    <div className="font-display text-xs font-extrabold">{baseTribe.name}</div>
                  </div>
                  <div className={cn("rounded-xl p-2 text-center", otherAccent)}>
                    <div className="text-lg">{otherTribe.emoji}</div>
                    <div className="font-display text-xs font-extrabold">{otherTribe.name}</div>
                  </div>
                </div>

                {ASPECTS.filter((a) => selected.has(a.key)).map(({ key, label, icon: Icon }) => {
                  const baseRows = aspectRows(key, baseTribe, baseContent);
                  const otherRows = aspectRows(key, otherTribe, otherContent);
                  return (
                    <div key={key} className="rounded-2xl border-2 border-border overflow-hidden">
                      <div className="flex items-center gap-2 bg-muted px-3 py-2">
                        <Icon className="h-4 w-4 text-primary" />
                        <h4 className="font-display text-sm font-extrabold uppercase tracking-wider">{label}</h4>
                      </div>
                      <div className="p-3 space-y-2">
                        {baseRows.map((r, i) => (
                          <div key={i} className="grid grid-cols-[110px_1fr_1fr] gap-2 items-start">
                            <div className="text-[10px] font-extrabold uppercase tracking-wider text-muted-foreground pt-3">
                              {r.label}
                            </div>
                            <Cell accent={baseAccent}>{r.value}</Cell>
                            <Cell accent={otherAccent}>{otherRows[i]?.value}</Cell>
                          </div>
                        ))}
                      </div>
                    </div>
                  );
                })}
              </div>
            </ScrollArea>
          )}
        </div>

        {/* Footer */}
        <div className="flex items-center justify-between gap-2 border-t bg-muted/30 px-5 py-3">
          <div className="flex items-center gap-1.5 flex-wrap">
            {step !== "aspects" && (
              <Badge variant="outline" className="font-bold">
                {selected.size} aspect{selected.size === 1 ? "" : "s"}
              </Badge>
            )}
            {step === "result" && otherTribe && (
              <Badge variant="outline" className="font-bold">vs {otherTribe.name}</Badge>
            )}
          </div>
          <div className="flex items-center gap-2">
            {step !== "aspects" && (
              <Button
                variant="outline"
                size="sm"
                className="font-extrabold"
                onClick={() => setStep(step === "result" ? "tribe" : "aspects")}
              >
                <ArrowLeft className="h-4 w-4 mr-1" /> Back
              </Button>
            )}
            {step === "aspects" && (
              <Button
                size="sm"
                className="font-extrabold"
                disabled={selected.size === 0}
                onClick={() => setStep("tribe")}
              >
                Next <ArrowRight className="h-4 w-4 ml-1" />
              </Button>
            )}
            {step === "tribe" && (
              <Button
                size="sm"
                className="font-extrabold"
                disabled={!otherId}
                onClick={() => setStep("result")}
              >
                Proceed <ArrowRight className="h-4 w-4 ml-1" />
              </Button>
            )}
            {step === "result" && (
              <Button size="sm" className="font-extrabold" onClick={() => handleOpenChange(false)}>
                Done
              </Button>
            )}
          </div>
        </div>
      </DialogContent>
    </Dialog>
  );
};

import { useEffect, useMemo, useState } from "react";
import { Link } from "react-router-dom";
import { AppShell } from "@/components/AppShell";
import { Logo } from "@/components/Logo";
import { Input } from "@/components/ui/input";
import { Card } from "@/components/ui/card";
import { Search, Sparkles, ChevronRight, Clock } from "lucide-react";
import { allTribes, popularTribes, getTribe } from "@/data/tribes";
import { loadUser } from "@/data/userStore";
import { Carousel, CarouselContent, CarouselItem } from "@/components/ui/carousel";
import { cn } from "@/lib/utils";

const Home = () => {
  const [q, setQ] = useState("");
  const [recents, setRecents] = useState<string[]>([]);

  useEffect(() => {
    setRecents(loadUser().recents);
  }, []);

  const results = useMemo(() => {
    if (!q.trim()) return [];
    const s = q.toLowerCase();
    return allTribes.filter((t) => t.name.toLowerCase().includes(s) || t.cluster.toLowerCase().includes(s)).slice(0, 6);
  }, [q]);

  return (
    <AppShell>
      <div className="px-5 pt-5 space-y-7 animate-fade-in">
        {/* Search */}
        <div className="relative">
          <Search className="absolute left-4 top-1/2 -translate-y-1/2 h-5 w-5 text-muted-foreground" strokeWidth={2.6} />
          <Input
            value={q}
            onChange={(e) => setQ(e.target.value)}
            placeholder="Search by tribe or cluster…"
            className="h-14 rounded-2xl border-2 border-border bg-card pl-12 pr-4 text-base font-semibold shadow-card focus-visible:ring-primary"
          />
          {results.length > 0 && (
            <Card className="absolute left-0 right-0 top-16 z-20 overflow-hidden border-2 border-border shadow-tribal">
              {results.map((r) => (
                <Link
                  key={r.id}
                  to={`/tribe/${r.id}`}
                  onClick={() => setQ("")}
                  className="flex items-center justify-between px-4 py-3 hover:bg-muted transition-smooth border-b last:border-0"
                >
                  <div>
                    <p className="font-bold text-foreground">{r.name}</p>
                    <p className="text-xs text-muted-foreground">{r.cluster} · {r.group.toUpperCase()}</p>
                  </div>
                  <ChevronRight className="h-4 w-4 text-muted-foreground" />
                </Link>
              ))}
            </Card>
          )}
        </div>

        {/* Hero */}
        <div className="text-center space-y-3">
          <div className="mx-auto inline-flex rounded-full bg-gradient-maroon p-4 shadow-tribal">
            <Logo variant="light" size={64} />
          </div>
          <h2 className="font-display text-2xl font-extrabold text-primary tracking-tight">MindaKnow</h2>
          <p className="text-sm text-muted-foreground px-4 leading-relaxed">
            Journey through the rich tapestry of Mindanao&apos;s indigenous tribes — their language, art, music, and traditions.
          </p>
        </div>

        {/* Explore by Group */}
        <section className="space-y-3">
          <h3 className="font-display text-lg font-extrabold text-foreground flex items-center gap-2">
            <Sparkles className="h-5 w-5 text-gold" /> Explore by Group
          </h3>
          <div className="grid grid-cols-2 gap-3">
            <Link
              to="/moro"
              className="group relative overflow-hidden rounded-3xl bg-gradient-jalapeno p-5 shadow-tribal transition-smooth hover:scale-[1.03] active:scale-[0.98] aspect-[4/5]"
            >
              <div className="absolute inset-0 pattern-floral opacity-90" />
              <div className="absolute inset-0 bg-gradient-to-t from-black/40 to-transparent" />
              <div className="relative z-10 flex h-full flex-col justify-between text-jalapeno-foreground">
                <span className="inline-block self-start rounded-full bg-gold px-3 py-1 text-[10px] font-extrabold uppercase tracking-wider text-gold-foreground">Moro</span>
                <div>
                  <p className="font-display text-2xl font-extrabold">Moro</p>
                  <p className="text-xs font-semibold opacity-90">Okir motifs · Coastal tribes</p>
                </div>
              </div>
            </Link>
            <Link
              to="/lumad"
              className="group relative overflow-hidden rounded-3xl p-5 shadow-tribal transition-smooth hover:scale-[1.03] active:scale-[0.98] aspect-[4/5] bg-gradient-lumad"
            >
              <div className="absolute inset-0 pattern-diamonds opacity-90" />
              <div className="absolute inset-0 bg-gradient-to-t from-black/40 to-transparent" />
              <div className="relative z-10 flex h-full flex-col justify-between text-primary-foreground">
                <span className="inline-block self-start rounded-full bg-lumad-yellow px-3 py-1 text-[10px] font-extrabold uppercase tracking-wider text-lumad-black">Lumad</span>
                <div>
                  <p className="font-display text-2xl font-extrabold">Lumad</p>
                  <p className="text-xs font-semibold opacity-90">Geometric art · Highland tribes</p>
                </div>
              </div>
            </Link>
          </div>
        </section>

        {/* Quick Access */}
        <section className="space-y-3">
          <h3 className="font-display text-lg font-extrabold text-foreground">Quick Access</h3>
          <Carousel opts={{ align: "start", loop: false }} className="w-full">
            <CarouselContent className="-ml-3">
              {popularTribes.map((t) => (
                <CarouselItem key={t.id} className="pl-3 basis-[78%]">
                  <Link
                    to={`/tribe/${t.id}`}
                    className={cn(
                      "block overflow-hidden rounded-2xl shadow-tribal transition-smooth hover:scale-[1.02] active:scale-[0.98]",
                      t.group === "moro" ? "bg-gradient-jalapeno" : "bg-gradient-lumad"
                    )}
                  >
                    <div className={cn(
                      "relative flex items-center justify-between p-4 text-primary-foreground",
                      t.group === "moro" ? "pattern-floral" : "pattern-diamonds"
                    )}>
                      <div className="relative z-10">
                        <p className="text-[10px] font-extrabold uppercase tracking-wider opacity-80">{t.group}</p>
                        <p className="font-display text-xl font-extrabold leading-tight">{t.name}</p>
                        <p className="mt-1 text-xs font-semibold opacity-90">{t.notable}</p>
                      </div>
                      <div className="relative z-10 flex h-16 w-16 items-center justify-center rounded-2xl bg-white/15 text-3xl backdrop-blur">
                        {t.emoji}
                      </div>
                    </div>
                  </Link>
                </CarouselItem>
              ))}
            </CarouselContent>
          </Carousel>
        </section>

        {/* Recently Visited */}
        <section className="space-y-3">
          <h3 className="font-display text-lg font-extrabold text-foreground flex items-center gap-2">
            <Clock className="h-5 w-5 text-primary" /> Recently Visited
          </h3>
          {recents.length === 0 ? (
            <Card className="rounded-2xl border-2 border-dashed border-border bg-card/60 p-5 text-center text-sm text-muted-foreground">
              No tribes visited yet. Start exploring above!
            </Card>
          ) : (
            <div className="space-y-2">
              {recents.map((id) => {
                const tr = getTribe(id);
                if (!tr) return null;
                return (
                  <Link
                    key={id}
                    to={`/tribe/${id}`}
                    className="flex items-center justify-between rounded-2xl border border-border bg-card p-3 shadow-card hover:border-primary transition-smooth"
                  >
                    <div className="flex items-center gap-3">
                      <div className={cn(
                        "flex h-11 w-11 items-center justify-center rounded-xl text-2xl",
                        tr.group === "moro" ? "bg-jalapeno/15" : "bg-maroon-bright/15"
                      )}>{tr.emoji}</div>
                      <div>
                        <p className="font-bold text-foreground">{tr.name}</p>
                        <p className="text-xs text-muted-foreground">{tr.cluster}</p>
                      </div>
                    </div>
                    <ChevronRight className="h-4 w-4 text-muted-foreground" />
                  </Link>
                );
              })}
            </div>
          )}
        </section>
      </div>
    </AppShell>
  );
};

export default Home;

import { Link } from "react-router-dom";
import { AppShell } from "@/components/AppShell";
import { moroClusters, lumadClusters, type Cluster } from "@/data/tribes";
import { ChevronRight } from "lucide-react";
import { cn } from "@/lib/utils";

interface Props {
  group: "moro" | "lumad";
}

const GroupSelection = ({ group }: Props) => {
  const clusters = group === "moro" ? moroClusters : lumadClusters;
  const isMoro = group === "moro";

  return (
    <AppShell
      title={isMoro ? "Moro" : "Lumad"}
      variant={isMoro ? "jalapeno" : "lumad"}
      pattern={isMoro ? "floral" : "diamonds"}
    >
      <div className="px-5 pt-5 space-y-5 animate-fade-in">
        <div className={cn(
          "rounded-3xl p-5 text-primary-foreground shadow-tribal relative overflow-hidden",
          isMoro ? "bg-gradient-jalapeno" : "bg-gradient-lumad"
        )}>
          <div className={cn("absolute inset-0", isMoro ? "pattern-floral" : "pattern-diamonds")} />
          <div className="relative z-10">
            <p className="text-[11px] font-extrabold uppercase tracking-widest opacity-80">
              {isMoro ? "Islamized peoples" : "Indigenous peoples"}
            </p>
            <h2 className="font-display text-3xl font-extrabold mt-1">
              {isMoro ? "Moro Tribes" : "Lumad Tribes"}
            </h2>
            <p className="mt-2 text-sm font-semibold opacity-90 leading-relaxed">
              {isMoro
                ? "Coastal and lake-dwelling communities renowned for okir art, kulintang music, and rich textile traditions."
                : "Highland and forest-dwelling indigenous peoples celebrated for geometric art, woven textiles, and ancestral wisdom."}
            </p>
          </div>
        </div>

        <h3 className="font-display text-lg font-extrabold text-foreground">Clusters</h3>

        <div className="space-y-3">
          {clusters.map((c: Cluster) => (
            <Link
              key={c.id}
              to={`/cluster/${c.id}`}
              className={cn(
                "group block overflow-hidden rounded-2xl border-2 bg-card shadow-card transition-smooth hover:scale-[1.01] hover:shadow-tribal",
                isMoro ? "border-jalapeno/30 hover:border-jalapeno" : "border-maroon-bright/30 hover:border-maroon-bright"
              )}
            >
              <div className="flex items-center gap-4 p-4">
                <div className={cn(
                  "flex h-16 w-16 shrink-0 items-center justify-center rounded-2xl text-3xl text-primary-foreground shadow-soft",
                  isMoro ? "bg-gradient-jalapeno pattern-floral" : "bg-gradient-lumad pattern-diamonds"
                )}>
                  <span className="relative z-10">{c.emoji}</span>
                </div>
                <div className="flex-1 min-w-0">
                  <p className="font-display text-base font-extrabold text-foreground truncate">{c.name}</p>
                  <p className="text-xs text-muted-foreground font-semibold">{c.notable}</p>
                  <div className="mt-1.5 flex flex-wrap gap-1">
                    {c.tribes.slice(0, 3).map((t) => (
                      <span key={t.id} className={cn(
                        "rounded-full px-2 py-0.5 text-[10px] font-bold",
                        isMoro ? "bg-jalapeno/15 text-jalapeno" : "bg-maroon-bright/15 text-maroon-bright"
                      )}>{t.name}</span>
                    ))}
                    {c.tribes.length > 3 && (
                      <span className="rounded-full bg-muted px-2 py-0.5 text-[10px] font-bold text-muted-foreground">
                        +{c.tribes.length - 3}
                      </span>
                    )}
                  </div>
                </div>
                <ChevronRight className={cn(
                  "h-5 w-5 transition-smooth group-hover:translate-x-1",
                  isMoro ? "text-jalapeno" : "text-maroon-bright"
                )} />
              </div>
            </Link>
          ))}
        </div>
      </div>
    </AppShell>
  );
};

export default GroupSelection;

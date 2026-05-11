import { Link, useParams } from "react-router-dom";
import { AppShell } from "@/components/AppShell";
import { getCluster } from "@/data/tribes";
import { ChevronRight } from "lucide-react";
import { cn } from "@/lib/utils";

const ClusterDetail = () => {
  const { id } = useParams<{ id: string }>();
  const cluster = id ? getCluster(id) : undefined;
  const isMoro = cluster?.group === "moro";

  if (!cluster) {
    return (
      <AppShell title="Not found" showBack>
        <div className="p-6 text-center text-muted-foreground">Cluster not found.</div>
      </AppShell>
    );
  }

  return (
    <AppShell
      title={cluster.name}
      variant={isMoro ? "jalapeno" : "lumad"}
      pattern={isMoro ? "floral" : "diamonds"}
      showBack
    >
      <div className="px-5 pt-5 space-y-5 animate-fade-in">
        <div className={cn(
          "rounded-3xl p-5 text-primary-foreground shadow-tribal relative overflow-hidden",
          isMoro ? "bg-gradient-jalapeno" : "bg-gradient-lumad"
        )}>
          <div className={cn("absolute inset-0", isMoro ? "pattern-floral" : "pattern-diamonds")} />
          <div className="relative z-10">
            <p className="text-[11px] font-extrabold uppercase tracking-widest opacity-80">
              {isMoro ? "Moro" : "Lumad"} Cluster
            </p>
            <h2 className="font-display text-3xl font-extrabold mt-1">{cluster.name}</h2>
            <p className="mt-2 text-sm font-semibold opacity-90">{cluster.notable}</p>
          </div>
        </div>

        <h3 className="font-display text-lg font-extrabold text-foreground">Tribes ({cluster.tribes.length})</h3>

        <div className="space-y-2">
          {cluster.tribes.map((t) => (
            <Link
              key={t.id}
              to={`/tribe/${t.id}`}
              className="group flex items-center justify-between rounded-2xl border-2 border-border bg-card p-4 shadow-card transition-smooth hover:border-primary hover:shadow-tribal"
            >
              <div className="flex items-center gap-3">
                <div className={cn(
                  "flex h-12 w-12 items-center justify-center rounded-xl text-2xl",
                  isMoro ? "bg-jalapeno/15" : "bg-maroon-bright/15"
                )}>{t.emoji}</div>
                <div>
                  <p className="font-display text-base font-extrabold text-foreground">{t.name}</p>
                  <p className="text-xs font-semibold text-muted-foreground">{t.notable}</p>
                </div>
              </div>
              <ChevronRight className="h-5 w-5 text-muted-foreground transition-smooth group-hover:translate-x-1 group-hover:text-primary" />
            </Link>
          ))}
        </div>
      </div>
    </AppShell>
  );
};

export default ClusterDetail;

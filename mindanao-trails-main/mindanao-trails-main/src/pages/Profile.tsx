import { useEffect, useMemo, useState } from "react";
import { AppShell } from "@/components/AppShell";
import { Card } from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Progress } from "@/components/ui/progress";
import { Dialog, DialogContent, DialogHeader, DialogTitle, DialogDescription } from "@/components/ui/dialog";
import { LogOut, Star, MapPin, Trophy, Languages, BookOpen, User as UserIcon } from "lucide-react";
import { loadUser, saveUser } from "@/data/userStore";
import { allTribes, getTribe } from "@/data/tribes";
import { toast } from "sonner";
import { cn } from "@/lib/utils";

const ethnicities = [
  { id: "moro", label: "Moro", color: "bg-jalapeno text-jalapeno-foreground" },
  { id: "lumad", label: "Lumad", color: "bg-maroon-bright text-primary-foreground" },
  { id: "visayan", label: "Visayan", color: "bg-cerulean text-cerulean-foreground" },
  { id: "tagalog", label: "Tagalog", color: "bg-gold text-gold-foreground" },
  { id: "ilocano", label: "Ilocano", color: "bg-primary text-primary-foreground" },
  { id: "other", label: "Other", color: "bg-muted text-muted-foreground" },
];

const Profile = () => {
  const [user, setUser] = useState(loadUser());
  const [open, setOpen] = useState(false);
  const [name, setName] = useState("");
  const [ethnicity, setEthnicity] = useState("");

  useEffect(() => {
    if (!user.name || !user.ethnicity) setOpen(true);
  }, [user.name, user.ethnicity]);

  const stats = useMemo(() => {
    const topGroup = Object.entries(user.visitsByGroup).sort((a, b) => b[1] - a[1])[0]?.[0];
    const topCluster = Object.entries(user.visitsByCluster).sort((a, b) => b[1] - a[1])[0]?.[0];
    const topTribeId = Object.entries(user.visitsByTribe).sort((a, b) => b[1] - a[1])[0]?.[0];
    const favTribeId = user.favorites[0];
    return {
      topGroup: topGroup ? topGroup.toUpperCase() : "—",
      topCluster: topCluster || "—",
      topTribe: topTribeId ? getTribe(topTribeId)?.name || "—" : "—",
      favTribe: favTribeId ? getTribe(favTribeId)?.name || "—" : "—",
    };
  }, [user]);

  const totalTribes = allTribes.length;
  const visitedCount = Object.keys(user.visitsByTribe).length;
  const generalProgress = Math.round((visitedCount / totalTribes) * 100);
  const langProgress = Math.min(100, Math.round((user.audioPlays / (totalTribes * 11)) * 100));
  const quizProgress = Math.min(100, Math.round((user.quizzesCompleted / 21) * 100));

  const submit = () => {
    if (!name.trim() || !ethnicity) {
      toast("Please fill in both fields");
      return;
    }
    const u = { ...user, name: name.trim(), ethnicity };
    saveUser(u);
    setUser(u);
    setOpen(false);
    toast("Welcome to MindaKnow! 🎉");
  };

  const logout = () => {
    localStorage.removeItem("mindaknow.user.v1");
    setUser(loadUser());
    setName("");
    setEthnicity("");
    setOpen(true);
    toast("Logged out");
  };

  return (
    <AppShell title="Profile">
      <div className="px-5 pt-5 space-y-5 animate-fade-in">
        {/* Header card */}
        <Card className="relative overflow-hidden rounded-3xl border-0 bg-gradient-maroon p-5 text-primary-foreground shadow-tribal">
          <div className="absolute inset-0 pattern-floral" />
          <div className="relative z-10 flex items-center gap-4">
            <div className="flex h-16 w-16 items-center justify-center rounded-2xl bg-gold text-3xl text-gold-foreground shadow-soft">
              <UserIcon className="h-8 w-8" strokeWidth={2.6} />
            </div>
            <div className="flex-1 min-w-0">
              <p className="text-[11px] font-extrabold uppercase tracking-widest opacity-80">Cultural Explorer</p>
              <h2 className="font-display text-2xl font-extrabold truncate">{user.name || "Guest"}</h2>
              <p className="text-xs font-bold opacity-90 capitalize">Ethnicity: {user.ethnicity || "—"}</p>
            </div>
          </div>
        </Card>

        {/* Progress */}
        <Card className="rounded-3xl border-2 border-border p-5 shadow-card space-y-4">
          <h3 className="font-display text-base font-extrabold text-foreground flex items-center gap-2">
            <Trophy className="h-5 w-5 text-gold" /> Progress
          </h3>
          {[
            { icon: Star, label: "Overall", val: generalProgress, color: "bg-primary" },
            { icon: Languages, label: "Languages (audio)", val: langProgress, color: "bg-jalapeno" },
            { icon: BookOpen, label: "Quizzes", val: quizProgress, color: "bg-gold" },
          ].map((p) => (
            <div key={p.label} className="space-y-1.5">
              <div className="flex items-center justify-between text-xs font-bold">
                <span className="flex items-center gap-1.5 text-foreground"><p.icon className="h-3.5 w-3.5" />{p.label}</span>
                <span className="text-muted-foreground">{p.val}%</span>
              </div>
              <Progress value={p.val} className="h-2.5" />
            </div>
          ))}
        </Card>

        {/* Stats */}
        <div className="grid grid-cols-2 gap-3">
          {[
            { label: "Most Visited Group", value: stats.topGroup, color: "bg-gradient-jalapeno" },
            { label: "Most Visited Cluster", value: stats.topCluster, color: "bg-gradient-lumad" },
            { label: "Most Visited Tribe", value: stats.topTribe, color: "bg-gradient-gold text-gold-foreground" },
            { label: "Favorite Tribe", value: stats.favTribe, color: "bg-cerulean text-cerulean-foreground" },
          ].map((s) => (
            <Card key={s.label} className={cn("relative overflow-hidden rounded-2xl border-0 p-4 text-primary-foreground shadow-card", s.color)}>
              <div className="absolute inset-0 pattern-diamonds opacity-40" />
              <div className="relative z-10">
                <p className="text-[10px] font-extrabold uppercase tracking-wider opacity-90">{s.label}</p>
                <p className="font-display text-base font-extrabold mt-1 truncate">{s.value}</p>
              </div>
            </Card>
          ))}
        </div>

        <Button
          onClick={logout}
          variant="outline"
          className="w-full h-14 rounded-2xl border-2 border-destructive/40 text-destructive hover:bg-destructive hover:text-destructive-foreground font-extrabold text-base"
        >
          <LogOut className="h-5 w-5 mr-2" /> Log Out
        </Button>
      </div>

      {/* Onboarding dialog */}
      <Dialog open={open} onOpenChange={(v) => { if (user.name && user.ethnicity) setOpen(v); }}>
        <DialogContent className="rounded-3xl border-2 border-primary/30 max-w-sm">
          <DialogHeader>
            <DialogTitle className="font-display text-2xl font-extrabold text-primary">Welcome! 👋</DialogTitle>
            <DialogDescription className="font-semibold">
              Let&apos;s personalize your MindaKnow journey.
            </DialogDescription>
          </DialogHeader>
          <div className="space-y-4">
            <div>
              <label className="text-xs font-extrabold uppercase tracking-wider text-muted-foreground mb-1.5 block">Your name</label>
              <Input
                value={name}
                onChange={(e) => setName(e.target.value)}
                placeholder="e.g. Juan dela Cruz"
                className="h-12 rounded-xl border-2 font-semibold"
              />
            </div>
            <div>
              <label className="text-xs font-extrabold uppercase tracking-wider text-muted-foreground mb-2 block flex items-center gap-1">
                <MapPin className="h-3.5 w-3.5" /> Pick your ethnicity
              </label>
              <div className="grid grid-cols-3 gap-2">
                {ethnicities.map((e) => (
                  <button
                    key={e.id}
                    onClick={() => setEthnicity(e.id)}
                    className={cn(
                      "rounded-xl px-2 py-3 text-xs font-extrabold transition-smooth border-2",
                      ethnicity === e.id
                        ? cn(e.color, "border-primary scale-105 shadow-tribal")
                        : "border-border bg-card text-foreground hover:border-primary"
                    )}
                  >
                    {e.label}
                  </button>
                ))}
              </div>
              <p className="mt-2 text-[11px] text-muted-foreground italic">A cute Philippine map picker is on the way.</p>
            </div>
            <Button
              onClick={submit}
              className="w-full h-12 rounded-xl bg-gradient-maroon text-base font-extrabold hover:opacity-95"
            >
              Start Exploring
            </Button>
          </div>
        </DialogContent>
      </Dialog>
    </AppShell>
  );
};

export default Profile;

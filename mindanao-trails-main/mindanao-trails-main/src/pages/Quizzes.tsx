import { useEffect, useState } from "react";
import { useNavigate } from "react-router-dom";
import { AppShell } from "@/components/AppShell";
import { Carousel, CarouselApi, CarouselContent, CarouselItem } from "@/components/ui/carousel";
import { Card } from "@/components/ui/card";
import { Progress } from "@/components/ui/progress";
import {
  AlertDialog,
  AlertDialogAction,
  AlertDialogCancel,
  AlertDialogContent,
  AlertDialogDescription,
  AlertDialogFooter,
  AlertDialogHeader,
  AlertDialogTitle,
} from "@/components/ui/alert-dialog";
import { Trophy, Target, Activity, Clock, Award } from "lucide-react";
import { cn } from "@/lib/utils";
import { loadUser } from "@/data/userStore";

const quizCategories = [
  { id: "moro", title: "Moro Quiz", subtitle: "Test your knowledge of Moro tribes", color: "jalapeno", icon: "🕌" },
  { id: "lumad", title: "Lumad Quiz", subtitle: "Explore Lumad traditions", color: "lumad", icon: "🔺" },
  { id: "general", title: "General Quiz", subtitle: "Mindanao culture mix", color: "maroon", icon: "🌟" },
];

const MAX_SCORE = 50; // 5 activities * ~10 pts

const Quizzes = () => {
  const navigate = useNavigate();
  const [api, setApi] = useState<CarouselApi>();
  const [selected, setSelected] = useState(0);
  const [confirmId, setConfirmId] = useState<string | null>(null);
  const user = loadUser();

  useEffect(() => {
    if (!api) return;
    setSelected(api.selectedScrollSnap());
    api.on("select", () => setSelected(api.selectedScrollSnap()));
  }, [api]);

  const active = quizCategories[selected];
  const bestForActive = user.bestScores?.[active.id] || 0;
  const lastForActive = user.lastScores?.[active.id] || 0;

  const overallBest = Math.max(0, ...Object.values(user.bestScores || {}));
  const overallProgress = Math.min(
    100,
    Math.round(
      (Object.values(user.bestScores || {}).reduce((a, b) => a + b, 0) /
        (quizCategories.length * MAX_SCORE)) *
        100,
    ),
  );

  return (
    <AppShell title="Quizzes">
      <div className="pt-6 space-y-6 animate-fade-in">
        <div className="px-5">
          <h2 className="font-display text-2xl font-extrabold text-primary">Pick a Challenge</h2>
          <p className="text-sm text-muted-foreground mt-1">Swipe to explore quiz categories</p>
        </div>

        <Carousel setApi={setApi} opts={{ loop: true, align: "center" }} className="w-full">
          <CarouselContent className="-ml-4 py-2">
            {quizCategories.map((q, idx) => (
              <CarouselItem key={q.id} className="pl-4 basis-[78%]">
                <button
                  onClick={() => setConfirmId(q.id)}
                  className={cn(
                    "relative h-72 w-full overflow-hidden rounded-3xl shadow-tribal transition-all duration-500 text-left",
                    idx === selected ? "scale-100 opacity-100" : "scale-90 opacity-60",
                    q.color === "jalapeno" && "bg-gradient-jalapeno",
                    q.color === "lumad" && "bg-gradient-lumad",
                    q.color === "maroon" && "bg-gradient-maroon",
                  )}
                >
                  <div className={cn("absolute inset-0 opacity-90", q.color === "jalapeno" ? "pattern-floral" : "pattern-diamonds")} />
                  <div className="absolute inset-0 bg-gradient-to-t from-black/50 via-transparent to-transparent" />
                  <div className="relative z-10 flex h-full flex-col justify-between p-6 text-primary-foreground">
                    <div className="flex items-start justify-between">
                      <span className="rounded-full bg-white/20 px-3 py-1 text-[10px] font-extrabold uppercase tracking-wider backdrop-blur">
                        Tap to Start
                      </span>
                      <span className="text-5xl">{q.icon}</span>
                    </div>
                    <div>
                      <p className="font-display text-3xl font-extrabold leading-tight text-tribal-shadow">{q.title}</p>
                      <p className="mt-1 text-sm font-semibold opacity-95">{q.subtitle}</p>
                      <p className="mt-2 text-xs font-bold opacity-80">5 activities · 60s timer</p>
                    </div>
                  </div>
                </button>
              </CarouselItem>
            ))}
          </CarouselContent>
        </Carousel>

        {/* Indicators */}
        <div className="flex justify-center gap-2">
          {quizCategories.map((_, i) => (
            <button
              key={i}
              onClick={() => api?.scrollTo(i)}
              className={cn("h-2 rounded-full transition-all", i === selected ? "w-8 bg-primary" : "w-2 bg-muted-foreground/40")}
              aria-label={`Go to quiz ${i + 1}`}
            />
          ))}
        </div>

        {/* Stats */}
        <div className="px-5 space-y-3">
          <h3 className="font-display text-lg font-extrabold text-foreground">Your Stats</h3>

          <Card className="rounded-2xl border-2 border-border bg-card p-4 shadow-card space-y-3">
            <div className="flex items-center justify-between">
              <div className="flex items-center gap-2">
                <Activity className="h-4 w-4 text-primary" />
                <p className="font-display text-sm font-extrabold text-foreground">Overall Quiz Progress</p>
              </div>
              <span className="font-display text-sm font-extrabold text-primary">{overallProgress}%</span>
            </div>
            <Progress value={overallProgress} className="h-3" />
            <p className="text-xs font-semibold text-muted-foreground">
              Combined best across all 3 quiz categories
            </p>
          </Card>

          <div className="grid grid-cols-2 gap-3">
            <Card className="rounded-2xl border-2 border-border bg-card p-4 shadow-card">
              <Trophy className="h-5 w-5 text-accent" />
              <p className="mt-2 text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Highest Score</p>
              <p className="font-display text-2xl font-extrabold text-primary">{overallBest}</p>
              <p className="text-[10px] font-semibold text-muted-foreground">out of {MAX_SCORE}</p>
            </Card>
            <Card className="rounded-2xl border-2 border-border bg-card p-4 shadow-card">
              <Award className="h-5 w-5 text-primary" />
              <p className="mt-2 text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Quizzes Taken</p>
              <p className="font-display text-2xl font-extrabold text-primary">{user.totalQuizRuns || 0}</p>
              <p className="text-[10px] font-semibold text-muted-foreground">runs completed</p>
            </Card>
          </div>

          <Card className="rounded-2xl border-2 border-border bg-card p-4 shadow-card space-y-3">
            <div className="flex items-center gap-2">
              <Target className="h-4 w-4 text-primary" />
              <p className="font-display text-sm font-extrabold text-foreground">{active.title} · Records</p>
            </div>
            <div className="grid grid-cols-2 gap-3 text-center">
              <div className="rounded-xl bg-primary/5 p-3">
                <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Best</p>
                <p className="font-display text-xl font-extrabold text-primary">{bestForActive}</p>
              </div>
              <div className="rounded-xl bg-primary/5 p-3">
                <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Last</p>
                <p className="font-display text-xl font-extrabold text-primary">{lastForActive}</p>
              </div>
            </div>
            <div>
              <div className="mb-1 flex items-center justify-between text-[10px] font-bold uppercase tracking-wider text-muted-foreground">
                <span>Mastery</span>
                <span>{Math.round((bestForActive / MAX_SCORE) * 100)}%</span>
              </div>
              <Progress value={(bestForActive / MAX_SCORE) * 100} className="h-2" />
            </div>
          </Card>

          <Card className="flex items-center gap-3 rounded-2xl border-2 border-primary/20 bg-gradient-to-br from-primary/5 to-accent/5 p-4 shadow-card">
            <div className="flex h-11 w-11 items-center justify-center rounded-xl bg-primary/10 text-primary">
              <Clock className="h-5 w-5" />
            </div>
            <div>
              <p className="font-display text-sm font-extrabold text-foreground">60-Second Challenge</p>
              <p className="text-xs font-semibold text-muted-foreground">5 activities · 1 random tribe each</p>
            </div>
          </Card>
        </div>
      </div>

      <AlertDialog open={confirmId !== null} onOpenChange={(o) => !o && setConfirmId(null)}>
        <AlertDialogContent className="rounded-3xl">
          <AlertDialogHeader>
            <AlertDialogTitle className="font-display text-xl font-extrabold text-primary">
              Start {quizCategories.find((q) => q.id === confirmId)?.title}?
            </AlertDialogTitle>
            <AlertDialogDescription className="font-medium">
              You'll have <strong className="text-primary">60 seconds</strong> to complete 5 activities.
              The timer starts immediately when you confirm.
            </AlertDialogDescription>
          </AlertDialogHeader>
          <AlertDialogFooter>
            <AlertDialogCancel className="rounded-xl font-display font-extrabold">Cancel</AlertDialogCancel>
            <AlertDialogAction
              className="rounded-xl bg-gradient-maroon font-display font-extrabold shadow-tribal"
              onClick={() => {
                const id = confirmId;
                setConfirmId(null);
                if (id) navigate(`/quiz/${id}`);
              }}
            >
              Start Quiz
            </AlertDialogAction>
          </AlertDialogFooter>
        </AlertDialogContent>
      </AlertDialog>
    </AppShell>
  );
};

export default Quizzes;

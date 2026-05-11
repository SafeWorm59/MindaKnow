import { useEffect, useMemo, useRef, useState } from "react";
import { useNavigate, useParams } from "react-router-dom";
import { AppShell } from "@/components/AppShell";
import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import { Progress } from "@/components/ui/progress";
import { allTribes, moroClusters, lumadClusters } from "@/data/tribes";
import { recordQuizResult } from "@/data/userStore";
import { cn } from "@/lib/utils";
import { Clock, Trophy, Sparkles, Check, X, RotateCcw, Home } from "lucide-react";

type ActivityKind = "qa" | "qa2" | "matching" | "wordpick" | "qa3";

const ACTIVITIES: { kind: ActivityKind; label: string }[] = [
  { kind: "qa", label: "Q&A · Multiple Choice" },
  { kind: "qa2", label: "Q&A · Multiple Choice" },
  { kind: "matching", label: "Matching Type" },
  { kind: "wordpick", label: "Pick The Words" },
  { kind: "qa3", label: "Q&A · Multiple Choice" },
];

const TIME_LIMIT = 60;

const pickRandom = <T,>(arr: T[]): T => arr[Math.floor(Math.random() * arr.length)];

const QuizRun = () => {
  const { categoryId = "general" } = useParams();
  const navigate = useNavigate();

  const tribePool = useMemo(() => {
    if (categoryId === "moro") return moroClusters.flatMap((c) => c.tribes);
    if (categoryId === "lumad") return lumadClusters.flatMap((c) => c.tribes);
    return allTribes;
  }, [categoryId]);

  // assign a random tribe per activity
  const activityTribes = useMemo(
    () => ACTIVITIES.map(() => pickRandom(tribePool)),
    [tribePool]
  );

  const [step, setStep] = useState(0);
  const [score, setScore] = useState(0);
  const [time, setTime] = useState(TIME_LIMIT);
  const [answered, setAnswered] = useState(false);
  const [finished, setFinished] = useState(false);
  const [result, setResult] = useState<{ score: number; isBest: boolean; previousBest: number } | null>(null);

  // Timer
  useEffect(() => {
    if (finished) return;
    if (time <= 0) {
      finish();
      return;
    }
    const t = setTimeout(() => setTime((s) => s - 1), 1000);
    return () => clearTimeout(t);
  }, [time, finished]);

  const finish = (extra = 0) => {
    if (finished) return;
    const finalScore = score + extra;
    const r = recordQuizResult(categoryId, finalScore);
    setResult({ score: finalScore, ...r });
    setFinished(true);
  };

  const next = (gained: number) => {
    const newScore = score + gained;
    setScore(newScore);
    setAnswered(false);
    if (step + 1 >= ACTIVITIES.length) {
      const r = recordQuizResult(categoryId, newScore);
      setResult({ score: newScore, ...r });
      setFinished(true);
    } else {
      setStep((s) => s + 1);
    }
  };

  const activity = ACTIVITIES[step];
  const tribe = activityTribes[step];

  const titleByCat: Record<string, string> = {
    moro: "Moro Quiz",
    lumad: "Lumad Quiz",
    general: "General Quiz",
  };

  if (finished && result) {
    return (
      <AppShell title="Quiz Complete" showBottomNav={false} variant="maroon" pattern="okir">
        <div className="px-5 pt-8 space-y-6 animate-fade-in">
          <Card className="rounded-3xl border-2 border-primary/20 bg-gradient-maroon p-8 text-center text-primary-foreground shadow-tribal">
            {result.isBest && (
              <div className="mx-auto mb-3 inline-flex items-center gap-2 rounded-full bg-accent px-4 py-1.5 text-accent-foreground">
                <Sparkles className="h-4 w-4" />
                <span className="font-display text-xs font-extrabold uppercase tracking-wider">New Best Record!</span>
              </div>
            )}
            <Trophy className="mx-auto h-16 w-16 text-accent" strokeWidth={2.4} />
            <p className="mt-4 font-display text-sm font-bold uppercase tracking-widest opacity-90">Your Score</p>
            <p className="font-display text-7xl font-extrabold text-tribal-shadow">{result.score}</p>
            <p className="mt-1 text-sm font-semibold opacity-85">out of {ACTIVITIES.length * 10}</p>
            <p className="mt-4 text-xs font-semibold opacity-80">
              Previous Best: <span className="font-extrabold">{result.previousBest}</span>
            </p>
          </Card>
          <div className="grid grid-cols-2 gap-3">
            <Button size="lg" variant="outline" className="h-14 rounded-2xl border-2 font-display text-base font-extrabold" onClick={() => navigate("/quizzes")}>
              <Home className="mr-1 h-5 w-5" /> Quizzes
            </Button>
            <Button size="lg" className="h-14 rounded-2xl bg-gradient-maroon font-display text-base font-extrabold shadow-tribal" onClick={() => window.location.reload()}>
              <RotateCcw className="mr-1 h-5 w-5" /> Try Again
            </Button>
          </div>
        </div>
      </AppShell>
    );
  }

  return (
    <AppShell title={titleByCat[categoryId] || "Quiz"} showBottomNav={false} variant="maroon" pattern="okir">
      <div className="px-5 pt-4 space-y-4 animate-fade-in">
        {/* Header bar */}
        <div className="flex items-center justify-between gap-3">
          <div className="flex items-center gap-2 rounded-full bg-card px-3 py-1.5 shadow-card">
            <Clock className="h-4 w-4 text-primary" />
            <span className={cn("font-display text-sm font-extrabold tabular-nums", time <= 10 ? "text-destructive" : "text-foreground")}>
              {String(Math.floor(time / 60)).padStart(2, "0")}:{String(time % 60).padStart(2, "0")}
            </span>
          </div>
          <div className="rounded-full bg-primary px-3 py-1.5 text-primary-foreground shadow-soft">
            <span className="font-display text-xs font-extrabold uppercase tracking-wider">Score {score}</span>
          </div>
        </div>

        {/* Step progress */}
        <div className="space-y-1">
          <div className="flex items-center justify-between text-xs font-semibold text-muted-foreground">
            <span>Activity {step + 1} of {ACTIVITIES.length}</span>
            <span>{activity.label}</span>
          </div>
          <Progress value={((step) / ACTIVITIES.length) * 100} className="h-2" />
        </div>

        {/* Language indicator */}
        <Card className="flex items-center gap-3 rounded-2xl border-2 border-primary/20 bg-card p-3 shadow-card">
          <div className="flex h-11 w-11 items-center justify-center rounded-xl bg-gradient-gold text-2xl">
            {tribe.emoji}
          </div>
          <div className="min-w-0 flex-1">
            <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Language / Tribe</p>
            <p className="font-display text-base font-extrabold text-primary truncate">{tribe.name}</p>
          </div>
        </Card>

        {/* Activity content */}
        <div key={step} className="animate-fade-in">
          {(activity.kind === "qa" || activity.kind === "qa2" || activity.kind === "qa3") && (
            <QAActivity onAnswer={(correct) => next(correct ? 10 : 0)} answered={answered} setAnswered={setAnswered} />
          )}
          {activity.kind === "matching" && (
            <MatchingActivity onDone={(correctCount) => next(correctCount * 2 + (correctCount === 4 ? 2 : 0))} />
          )}
          {activity.kind === "wordpick" && (
            <WordPickActivity onDone={(correct, wrong) => next(Math.max(0, correct * 2 - wrong))} />
          )}
        </div>
      </div>
    </AppShell>
  );
};

/* ---------------- Activities ---------------- */

const QAActivity = ({
  onAnswer,
  answered,
  setAnswered,
}: {
  onAnswer: (correct: boolean) => void;
  answered: boolean;
  setAnswered: (b: boolean) => void;
}) => {
  const correctIdx = useMemo(() => Math.floor(Math.random() * 4), []);
  const [picked, setPicked] = useState<number | null>(null);

  const choose = (i: number) => {
    if (answered) return;
    setPicked(i);
    setAnswered(true);
    setTimeout(() => onAnswer(i === correctIdx), 700);
  };

  return (
    <Card className="rounded-3xl border-2 border-border bg-card p-5 shadow-card space-y-4">
      <div>
        <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Question</p>
        <p className="mt-1 font-display text-lg font-extrabold text-foreground leading-snug">
          text — sample question text placeholder?
        </p>
      </div>
      <div className="grid gap-2.5">
        {[0, 1, 2, 3].map((i) => {
          const state = picked === null
            ? "idle"
            : i === correctIdx
              ? "correct"
              : i === picked
                ? "wrong"
                : "dim";
          return (
            <button
              key={i}
              onClick={() => choose(i)}
              disabled={answered}
              className={cn(
                "flex items-center gap-3 rounded-2xl border-2 px-4 py-3.5 text-left font-display text-sm font-extrabold transition-smooth",
                state === "idle" && "border-border bg-background hover:border-primary hover:bg-primary/5",
                state === "correct" && "border-jalapeno bg-jalapeno/15 text-jalapeno",
                state === "wrong" && "border-destructive bg-destructive/15 text-destructive",
                state === "dim" && "border-border bg-background opacity-60",
              )}
              style={
                state === "correct"
                  ? { borderColor: "hsl(var(--jalapeno))", color: "hsl(var(--jalapeno))", backgroundColor: "hsl(var(--jalapeno) / 0.12)" }
                  : undefined
              }
            >
              <span className="flex h-7 w-7 shrink-0 items-center justify-center rounded-lg bg-primary/10 text-primary text-xs">
                {String.fromCharCode(65 + i)}
              </span>
              <span className="flex-1">text — choice {i + 1}</span>
              {state === "correct" && <Check className="h-4 w-4" />}
              {state === "wrong" && <X className="h-4 w-4" />}
            </button>
          );
        })}
      </div>
    </Card>
  );
};

const MatchingActivity = ({ onDone }: { onDone: (correct: number) => void }) => {
  // 4 pairs. Left = English ("text"). Right = Language word ("text"). Correct mapping is identity.
  const N = 4;
  // Shuffle right side order
  const rightOrder = useMemo(() => {
    const a = [0, 1, 2, 3];
    for (let i = a.length - 1; i > 0; i--) {
      const j = Math.floor(Math.random() * (i + 1));
      [a[i], a[j]] = [a[j], a[i]];
    }
    return a;
  }, []);

  const [pairs, setPairs] = useState<{ left: number; right: number }[]>([]);
  const [activeLeft, setActiveLeft] = useState<number | null>(null);
  const containerRef = useRef<HTMLDivElement>(null);
  const dotRefs = useRef<Record<string, HTMLElement | null>>({});
  const [tick, setTick] = useState(0);

  useEffect(() => {
    const r = () => setTick((t) => t + 1);
    window.addEventListener("resize", r);
    return () => window.removeEventListener("resize", r);
  }, []);

  const isLeftUsed = (i: number) => pairs.some((p) => p.left === i);
  const isRightUsed = (i: number) => pairs.some((p) => p.right === i);

  const tapLeft = (i: number) => {
    if (isLeftUsed(i)) {
      // remove
      setPairs((p) => p.filter((x) => x.left !== i));
      setActiveLeft(null);
      return;
    }
    setActiveLeft(i);
  };

  const tapRight = (i: number) => {
    if (isRightUsed(i)) {
      setPairs((p) => p.filter((x) => x.right !== i));
      return;
    }
    if (activeLeft === null) return;
    setPairs((p) => [...p.filter((x) => x.left !== activeLeft), { left: activeLeft, right: i }]);
    setActiveLeft(null);
    setTick((t) => t + 1);
  };

  const submit = () => {
    let correct = 0;
    for (const p of pairs) {
      if (rightOrder[p.right] === p.left) correct++;
    }
    onDone(correct);
  };

  // Compute SVG lines
  const getLines = () => {
    const c = containerRef.current;
    if (!c) return [];
    const cb = c.getBoundingClientRect();
    return pairs.map((p) => {
      const l = dotRefs.current[`L${p.left}`]?.getBoundingClientRect();
      const r = dotRefs.current[`R${p.right}`]?.getBoundingClientRect();
      if (!l || !r) return null;
      return {
        x1: l.left - cb.left + l.width / 2,
        y1: l.top - cb.top + l.height / 2,
        x2: r.left - cb.left + r.width / 2,
        y2: r.top - cb.top + r.height / 2,
        key: `${p.left}-${p.right}`,
      };
    }).filter(Boolean) as { x1: number; y1: number; x2: number; y2: number; key: string }[];
  };

  const lines = getLines();
  void tick;

  return (
    <Card className="rounded-3xl border-2 border-border bg-card p-5 shadow-card space-y-4">
      <div>
        <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Matching Type</p>
        <p className="mt-1 font-display text-base font-extrabold text-foreground">
          Tap a dot on the left, then tap a dot on the right to connect.
        </p>
      </div>

      <div ref={containerRef} className="relative grid grid-cols-2 gap-x-10 gap-y-3">
        <svg className="pointer-events-none absolute inset-0 h-full w-full" style={{ zIndex: 1 }}>
          {lines.map((l) => (
            <line
              key={l.key}
              x1={l.x1}
              y1={l.y1}
              x2={l.x2}
              y2={l.y2}
              stroke="hsl(var(--primary))"
              strokeWidth={3}
              strokeLinecap="round"
            />
          ))}
        </svg>

        {/* Left col (English) */}
        <div className="space-y-3">
          <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">English</p>
          {Array.from({ length: N }).map((_, i) => (
            <div key={i} className="flex items-center gap-2">
              <div className="flex-1 rounded-xl border-2 border-border bg-background px-3 py-2.5 font-display text-sm font-extrabold">
                text {i + 1}
              </div>
              <button
                onClick={() => tapLeft(i)}
                className={cn(
                  "relative z-10 h-5 w-5 rounded-full border-2 transition-smooth",
                  isLeftUsed(i)
                    ? "border-primary bg-primary"
                    : activeLeft === i
                      ? "border-accent bg-accent scale-125"
                      : "border-primary bg-card hover:bg-primary/20",
                )}
                ref={(el) => (dotRefs.current[`L${i}`] = el)}
                aria-label={`English ${i + 1}`}
              />
            </div>
          ))}
        </div>

        {/* Right col (Language) */}
        <div className="space-y-3">
          <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Language</p>
          {rightOrder.map((_, i) => (
            <div key={i} className="flex items-center gap-2">
              <button
                onClick={() => tapRight(i)}
                className={cn(
                  "relative z-10 h-5 w-5 rounded-full border-2 transition-smooth",
                  isRightUsed(i)
                    ? "border-primary bg-primary"
                    : "border-primary bg-card hover:bg-primary/20",
                )}
                ref={(el) => (dotRefs.current[`R${i}`] = el)}
                aria-label={`Language ${i + 1}`}
              />
              <div className="flex-1 rounded-xl border-2 border-border bg-background px-3 py-2.5 font-display text-sm font-extrabold">
                text {i + 1}
              </div>
            </div>
          ))}
        </div>
      </div>

      <Button
        size="lg"
        className="h-12 w-full rounded-2xl bg-gradient-maroon font-display text-base font-extrabold shadow-tribal"
        disabled={pairs.length < N}
        onClick={submit}
      >
        Confirm Matches ({pairs.length}/{N})
      </Button>
    </Card>
  );
};

const WordPickActivity = ({ onDone }: { onDone: (correct: number, wrong: number) => void }) => {
  // 16 words; ~6 are valid in language. Use seeded randomness via useMemo.
  const TOTAL = 16;
  const validSet = useMemo(() => {
    const s = new Set<number>();
    while (s.size < 6) s.add(Math.floor(Math.random() * TOTAL));
    return s;
  }, []);

  const [picked, setPicked] = useState<Set<number>>(new Set());

  const toggle = (i: number) => {
    setPicked((p) => {
      const n = new Set(p);
      if (n.has(i)) n.delete(i);
      else n.add(i);
      return n;
    });
  };

  const submit = () => {
    let correct = 0;
    let wrong = 0;
    picked.forEach((i) => {
      if (validSet.has(i)) correct++;
      else wrong++;
    });
    onDone(correct, wrong);
  };

  return (
    <Card className="rounded-3xl border-2 border-border bg-card p-5 shadow-card space-y-4">
      <div>
        <p className="text-[10px] font-bold uppercase tracking-wider text-muted-foreground">Pick The Words</p>
        <p className="mt-1 font-display text-base font-extrabold text-foreground">
          Select only words that exist in this language.
        </p>
      </div>
      <div className="flex flex-wrap gap-2">
        {Array.from({ length: TOTAL }).map((_, i) => {
          const on = picked.has(i);
          return (
            <button
              key={i}
              onClick={() => toggle(i)}
              className={cn(
                "rounded-xl border-2 px-3 py-2 font-display text-xs font-extrabold transition-smooth",
                on
                  ? "border-primary bg-primary text-primary-foreground shadow-soft"
                  : "border-border bg-background text-foreground hover:border-primary",
              )}
            >
              text {i + 1}
            </button>
          );
        })}
      </div>
      <Button
        size="lg"
        className="h-12 w-full rounded-2xl bg-gradient-maroon font-display text-base font-extrabold shadow-tribal"
        disabled={picked.size === 0}
        onClick={submit}
      >
        Confirm Selection ({picked.size})
      </Button>
    </Card>
  );
};

export default QuizRun;

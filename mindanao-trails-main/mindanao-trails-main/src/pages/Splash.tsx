import { useEffect } from "react";
import { useNavigate } from "react-router-dom";
import { Logo } from "@/components/Logo";
import { Loader2 } from "lucide-react";

const Splash = () => {
  const navigate = useNavigate();

  useEffect(() => {
    const t = setTimeout(() => navigate("/home"), 2200);
    return () => clearTimeout(t);
  }, [navigate]);

  return (
    <div className="mx-auto flex min-h-screen max-w-md flex-col items-center justify-center bg-gradient-tan px-6">
      <div className="absolute inset-0 pattern-okir opacity-40" />
      <div className="relative z-10 flex flex-col items-center gap-6 animate-scale-in">
        <div className="rounded-full bg-gradient-maroon p-6 shadow-tribal animate-pulse-glow">
          <Logo variant="light" size={92} />
        </div>
        <div className="text-center">
          <h1 className="font-display text-4xl font-extrabold text-primary tracking-tight">
            MindaKnow
          </h1>
          <p className="mt-2 text-sm font-semibold text-muted-foreground">
            Discover the heart of Mindanao culture
          </p>
        </div>
        <Loader2 className="mt-4 h-7 w-7 animate-spin text-primary" strokeWidth={2.6} />
      </div>
    </div>
  );
};

export default Splash;

import { Home, BookOpen, User } from "lucide-react";
import { NavLink } from "react-router-dom";
import { cn } from "@/lib/utils";

const items = [
  { to: "/home", label: "Home", icon: Home },
  { to: "/quizzes", label: "Quizzes", icon: BookOpen },
  { to: "/profile", label: "Profile", icon: User },
];

export const BottomNav = () => (
  <nav className="fixed bottom-0 left-0 right-0 z-40 mx-auto max-w-md border-t border-border/50 bg-card/95 backdrop-blur-xl shadow-tribal">
    <ul className="flex items-stretch justify-around px-2 py-2">
      {items.map(({ to, label, icon: Icon }) => (
        <li key={to} className="flex-1">
          <NavLink
            to={to}
            className={({ isActive }) =>
              cn(
                "flex flex-col items-center gap-1 py-2 rounded-xl transition-smooth",
                isActive
                  ? "text-primary bg-primary/10 font-bold"
                  : "text-muted-foreground hover:text-primary"
              )
            }
          >
            <Icon className="h-5 w-5" strokeWidth={2.4} />
            <span className="text-[11px] tracking-wide uppercase">{label}</span>
          </NavLink>
        </li>
      ))}
    </ul>
  </nav>
);

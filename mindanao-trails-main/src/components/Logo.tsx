import { cn } from "@/lib/utils";

interface LogoProps {
  className?: string;
  variant?: "dark" | "light";
  size?: number;
}

// Placeholder logo — stylized "M" inside a tribal okir-inspired badge
export const Logo = ({ className, variant = "dark", size = 44 }: LogoProps) => {
  const stroke = variant === "light" ? "hsl(39 60% 96%)" : "hsl(var(--primary))";
  const fill = variant === "light" ? "hsl(45 90% 55%)" : "hsl(var(--primary))";
  return (
    <svg
      width={size}
      height={size}
      viewBox="0 0 64 64"
      className={cn("shrink-0", className)}
      aria-label="MindaKnow logo"
    >
      <defs>
        <linearGradient id="lg-mk" x1="0" x2="1" y1="0" y2="1">
          <stop offset="0%" stopColor={fill} />
          <stop offset="100%" stopColor={variant === "light" ? "hsl(38 90% 50%)" : "hsl(var(--primary-glow))"} />
        </linearGradient>
      </defs>
      <circle cx="32" cy="32" r="30" fill="url(#lg-mk)" />
      <path
        d="M16 46V20l8 14 8-14 8 14 8-14v26"
        fill="none"
        stroke={variant === "light" ? "hsl(350 80% 22%)" : "hsl(39 60% 96%)"}
        strokeWidth="3.5"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <path
        d="M10 50c6-3 12-3 22-3s16 0 22 3"
        fill="none"
        stroke={stroke}
        strokeWidth="2"
        strokeLinecap="round"
        opacity="0.5"
      />
    </svg>
  );
};

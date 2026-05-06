import { ReactNode } from "react";
import { TopBar } from "./TopBar";
import { BottomNav } from "./BottomNav";

interface AppShellProps {
  children: ReactNode;
  title?: string;
  variant?: "maroon" | "jalapeno" | "lumad";
  pattern?: "okir" | "lumad" | "diamonds" | "floral" | "none";
  showBack?: boolean;
  showBottomNav?: boolean;
  showTopBar?: boolean;
}

export const AppShell = ({
  children,
  title,
  variant = "maroon",
  pattern = "none",
  showBack = false,
  showBottomNav = true,
  showTopBar = true,
}: AppShellProps) => (
  <div className="mx-auto flex min-h-screen max-w-md flex-col bg-gradient-tan">
    {showTopBar && <TopBar title={title} variant={variant} pattern={pattern} showBack={showBack} />}
    <main className={`flex-1 ${showBottomNav ? "pb-24" : "pb-4"}`}>{children}</main>
    {showBottomNav && <BottomNav />}
  </div>
);

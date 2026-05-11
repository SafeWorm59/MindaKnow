import { Menu, ArrowLeft } from "lucide-react";
import { Link, useNavigate } from "react-router-dom";
import { Logo } from "./Logo";
import { Sheet, SheetContent, SheetTrigger, SheetHeader, SheetTitle } from "@/components/ui/sheet";
import { Accordion, AccordionContent, AccordionItem, AccordionTrigger } from "@/components/ui/accordion";
import { moroClusters, lumadClusters } from "@/data/tribes";
import { cn } from "@/lib/utils";

interface TopBarProps {
  variant?: "maroon" | "jalapeno" | "lumad";
  title?: string;
  showBack?: boolean;
  showMenu?: boolean;
  pattern?: "okir" | "lumad" | "diamonds" | "floral" | "none";
}

const variantBg = {
  maroon: "bg-gradient-maroon",
  jalapeno: "bg-gradient-jalapeno",
  lumad: "bg-gradient-lumad",
};

export const TopBar = ({
  variant = "maroon",
  title,
  showBack = false,
  showMenu = true,
  pattern = "none",
}: TopBarProps) => {
  const navigate = useNavigate();
  return (
    <header
      className={cn(
        "sticky top-0 z-30 text-primary-foreground shadow-tribal",
        variantBg[variant]
      )}
    >
      <div
        className={cn(
          "relative flex items-center gap-3 px-4 py-3.5",
          pattern === "okir" && "pattern-floral",
          pattern === "lumad" && "pattern-diamonds",
          pattern === "diamonds" && "pattern-diamonds",
          pattern === "floral" && "pattern-floral"
        )}
      >
        {showBack ? (
          <button
            onClick={() => navigate(-1)}
            className="rounded-full p-2 hover:bg-white/15 transition-smooth"
            aria-label="Back"
          >
            <ArrowLeft className="h-5 w-5" strokeWidth={2.6} />
          </button>
        ) : (
          <Link to="/home" className="shrink-0">
            <Logo variant="light" size={36} />
          </Link>
        )}

        <h1 className="flex-1 truncate font-display text-lg font-extrabold tracking-tight text-tribal-shadow">
          {title ?? "MindaKnow"}
        </h1>

        {showMenu && (
          <Sheet>
            <SheetTrigger asChild>
              <button
                className="rounded-full p-2 hover:bg-white/15 transition-smooth"
                aria-label="Menu"
              >
                <Menu className="h-6 w-6" strokeWidth={2.6} />
              </button>
            </SheetTrigger>
            <SheetContent side="right" className="bg-sidebar text-sidebar-foreground border-sidebar-border w-80">
              <SheetHeader>
                <SheetTitle className="text-sidebar-foreground flex items-center gap-3">
                  <Logo variant="light" size={42} />
                  <span className="font-display text-xl font-extrabold">MindaKnow</span>
                </SheetTitle>
              </SheetHeader>

              <div className="mt-6 space-y-1">
                <Accordion type="single" collapsible className="w-full">
                  <AccordionItem value="tribes" className="border-sidebar-border">
                    <AccordionTrigger className="font-bold text-sidebar-foreground hover:text-sidebar-primary">
                      Browse Tribes
                    </AccordionTrigger>
                    <AccordionContent>
                      <div className="space-y-3">
                        <div>
                          <p className="text-xs font-bold uppercase tracking-wider text-sidebar-primary mb-1">Moro</p>
                          <ul className="space-y-1">
                            {moroClusters.map((c) => (
                              <li key={c.id}>
                                <Link to={`/cluster/${c.id}`} className="block rounded-md px-2 py-1.5 text-sm hover:bg-sidebar-accent">
                                  {c.name}
                                </Link>
                              </li>
                            ))}
                          </ul>
                        </div>
                        <div>
                          <p className="text-xs font-bold uppercase tracking-wider text-sidebar-primary mb-1">Lumad</p>
                          <ul className="space-y-1">
                            {lumadClusters.map((c) => (
                              <li key={c.id}>
                                <Link to={`/cluster/${c.id}`} className="block rounded-md px-2 py-1.5 text-sm hover:bg-sidebar-accent">
                                  {c.name}
                                </Link>
                              </li>
                            ))}
                          </ul>
                        </div>
                      </div>
                    </AccordionContent>
                  </AccordionItem>
                </Accordion>

                {[
                  { label: "Rate the App", to: "/rate" },
                  { label: "Settings", to: "/settings" },
                  { label: "About the Devs", to: "/about" },
                ].map((i) => (
                  <Link
                    key={i.to}
                    to={i.to}
                    className="block rounded-md px-3 py-2.5 text-sm font-semibold hover:bg-sidebar-accent"
                  >
                    {i.label}
                  </Link>
                ))}
              </div>
            </SheetContent>
          </Sheet>
        )}
      </div>
    </header>
  );
};

import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { BrowserRouter, Route, Routes } from "react-router-dom";
import { Toaster as Sonner } from "@/components/ui/sonner";
import { Toaster } from "@/components/ui/toaster";
import { TooltipProvider } from "@/components/ui/tooltip";
import Splash from "./pages/Splash";
import Home from "./pages/Home";
import GroupSelection from "./pages/GroupSelection";
import ClusterDetail from "./pages/ClusterDetail";
import TribeDetail from "./pages/TribeDetail";
import Quizzes from "./pages/Quizzes";
import QuizRun from "./pages/QuizRun";
import Profile from "./pages/Profile";
import NotFound from "./pages/NotFound.tsx";

const queryClient = new QueryClient();

const App = () => (
  <QueryClientProvider client={queryClient}>
    <TooltipProvider>
      <Toaster />
      <Sonner />
      <BrowserRouter>
        <Routes>
          <Route path="/" element={<Splash />} />
          <Route path="/home" element={<Home />} />
          <Route path="/moro" element={<GroupSelection group="moro" />} />
          <Route path="/lumad" element={<GroupSelection group="lumad" />} />
          <Route path="/cluster/:id" element={<ClusterDetail />} />
          <Route path="/tribe/:id" element={<TribeDetail />} />
          <Route path="/quizzes" element={<Quizzes />} />
          <Route path="/quiz/:categoryId" element={<QuizRun />} />
          <Route path="/profile" element={<Profile />} />
          {/* ADD ALL CUSTOM ROUTES ABOVE THE CATCH-ALL "*" ROUTE */}
          <Route path="*" element={<NotFound />} />
        </Routes>
      </BrowserRouter>
    </TooltipProvider>
  </QueryClientProvider>
);

export default App;

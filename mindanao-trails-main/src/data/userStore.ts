// Lightweight local store via localStorage for user, recents, favorites.
const KEY = "mindaknow.user.v1";

export interface UserData {
  name: string;
  ethnicity: string;
  recents: string[]; // tribe ids
  favorites: string[];
  visitsByGroup: Record<string, number>;
  visitsByCluster: Record<string, number>;
  visitsByTribe: Record<string, number>;
  audioPlays: number;
  quizzesCompleted: number;
  bestScores: Record<string, number>; // by quiz category id
  lastScores: Record<string, number>;
  totalQuizRuns: number;
}

const empty: UserData = {
  name: "",
  ethnicity: "",
  recents: [],
  favorites: [],
  visitsByGroup: {},
  visitsByCluster: {},
  visitsByTribe: {},
  audioPlays: 0,
  quizzesCompleted: 0,
  bestScores: {},
  lastScores: {},
  totalQuizRuns: 0,
};

export const recordQuizResult = (categoryId: string, score: number): { isBest: boolean; previousBest: number } => {
  const u = loadUser();
  const previousBest = u.bestScores[categoryId] || 0;
  const isBest = score > previousBest;
  if (isBest) u.bestScores[categoryId] = score;
  u.lastScores[categoryId] = score;
  u.quizzesCompleted = (u.quizzesCompleted || 0) + 1;
  u.totalQuizRuns = (u.totalQuizRuns || 0) + 1;
  saveUser(u);
  return { isBest, previousBest };
};

export const loadUser = (): UserData => {
  try {
    const raw = localStorage.getItem(KEY);
    if (!raw) return { ...empty };
    return { ...empty, ...JSON.parse(raw) };
  } catch {
    return { ...empty };
  }
};

export const saveUser = (data: UserData) => {
  localStorage.setItem(KEY, JSON.stringify(data));
};

export const recordVisit = (tribeId: string, cluster: string, group: string) => {
  const u = loadUser();
  u.recents = [tribeId, ...u.recents.filter((i) => i !== tribeId)].slice(0, 6);
  u.visitsByTribe[tribeId] = (u.visitsByTribe[tribeId] || 0) + 1;
  u.visitsByCluster[cluster] = (u.visitsByCluster[cluster] || 0) + 1;
  u.visitsByGroup[group] = (u.visitsByGroup[group] || 0) + 1;
  saveUser(u);
};

export const toggleFavorite = (tribeId: string) => {
  const u = loadUser();
  if (u.favorites.includes(tribeId)) u.favorites = u.favorites.filter((i) => i !== tribeId);
  else u.favorites = [tribeId, ...u.favorites];
  saveUser(u);
  return u.favorites.includes(tribeId);
};

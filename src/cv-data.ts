import es from "../cv.json";
import en from "../cv_english.json";

import type { Lang } from "@/cv";

export type CVData = typeof en;

export const cvs: Record<Lang, CVData> = {
  en,
  es: es as CVData,
};

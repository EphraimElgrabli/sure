import * as d3 from "d3";
import { isolate } from "utils/text_direction";

// d3.timeFormat only knows English month names. English pages keep the d3
// pattern; other languages format the same fields through Intl.
export function dateFormatter(pattern, options) {
  const lang = document.documentElement.lang;
  if (!lang || lang.startsWith("en")) return d3.timeFormat(pattern);

  const formatter = new Intl.DateTimeFormat(lang, {
    calendar: "gregory",
    ...options,
  });
  return (date) => isolate(formatter.format(date));
}

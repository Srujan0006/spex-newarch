// Replays runs of the reference model (fast.ml) on the engine's RTL: one line of input per cycle with changed inputs (i) and expected outputs (o), or
// r<N> for N cycles without a change. Every output in ports.h is compared in every cycle; exit 1 at the first difference.
#include "Vengine_top.h"
#include "verilated.h"
#include "ports.h"
#include <cstdio>
#include <cstdlib>
static Vengine_top* t;
static unsigned long long want[64], cycle = 0;
static void tick() { t->clock = 0; t->eval(); t->clock = 1; t->eval(); }
static void check() {
  cycle++;
  for (int k = 0; k < OUTS; k++)
    if (get(t, k) != want[k]) { fprintf(stderr, "cycle %llu: %s is %llx in the RTL and %llx in the model\n", cycle, out_name[k], get(t, k), want[k]); exit(1); }
}
int main() {
  t = new Vengine_top;
  t->clear = 1; tick(); tick(); t->clear = 0;
  char* line = nullptr; size_t n = 0;
  while (getline(&line, &n, stdin) > 0) {
    if (line[0] == 'r') { for (long k = atol(line + 1); k > 0; k--) { tick(); check(); } continue; }
    for (char* p = line + 1; *p == ' ';) {
      char kind = p[1]; int k = strtol(p + 2, &p, 10); unsigned long long v = strtoull(p + 1, &p, 16);
      if (kind == 'i') set(t, k, v); else want[k] = v;
    }
    tick(); check();
  }
  if (const char* f = getenv("SPEX_REPLAY_LOG")) if (FILE* o = fopen(f, "a")) { fprintf(o, "%llu\n", cycle); fclose(o); }
  return 0;
}

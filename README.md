# Erdős Problem 585 — Pyber–Rödl–Szemerédi Lower Bound (`n log log n` Edges Without Two Edge-Disjoint Cycles on the Same Vertex Set)

This repository contains a complete, `sorry`-free Lean 4 formalization by **Gemini Neon** of `Erdos585.erdos_585.variants.lower_bound` from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/d3dbc6f0a6e87ee69238d653b045db30ca5a6c63/FormalConjectures/ErdosProblems/585.lean).

## Theorem Statement

```lean
theorem Erdos585.erdos_585.variants.lower_bound :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop, ∃ G : SimpleGraph (Fin n),
      ¬ HasTwoEdgeDisjointCyclesSameVertexSet G ∧
      c * (n : ℝ) * Real.log (Real.log n) ≤ G.edgeSet.ncard
```

where `HasTwoEdgeDisjointCyclesSameVertexSet G` asserts the existence of two cycles `p`, `q` in `G` with identical vertex support and disjoint edge lists.

## Proof Overview

The proof formalizes the probabilistic layered-bipartite construction of **László Pyber, Vojtěch Rödl, and Endre Szemerédi** (*Graphs without 3-regular subgraphs*, J. Combin. Theory Ser. B 63 (1995), 41–54), adapted to avoid 4-regular subgraphs (and hence any pair of edge-disjoint cycles on the same vertex set):

1. **Cycle-pair to 4-regular subgraph**: Any two edge-disjoint cycles sharing the same vertex set form a nonempty 4-regular subgraph `H = (S, E)` (using `SimpleGraph.Walk.rotate` to verify exact degree 2 per cycle at every vertex).
2. **Layered bipartite probability space**: For `N = ⌊n/2⌋`, define rapidly growing denominators `D i = 2^(6^(i+2))` and layer sizes `b N i = ⌊N / D i⌋`. Take `A = Fin N` and `B = Σ i : Fin k, Fin (b N i)`. Each sample `ω : Sample N k` assigns every `a ∈ A` one neighbor `ω i a ∈ Fin (b N i)` in each layer `i < k`, giving an exact edge count of `N * k`.
3. **Threshold layer & density dichotomy**: Any 4-regular bipartite subgraph `(S_A, S_B, E)` with `|S_A| = |S_B| = m ≥ 4` has a largest layer `j` with `m ≤ 10 * b N j`. Layers above `j` contribute `< 4m / 9` edges and layer `j` contributes `≤ m` edges, forcing `j ≥ 1` and at least `t = ⌈5m/2⌉` edges into the union `L_j` of layers `< j`.
4. **Finite counting union bound**: For each fixed `m ∈ [4, N]`, exact fiber counting bounds the number of samples realizing any `t`-edge configuration in `U × W` (`U ⊆ A`, `W ⊆ L_j`, `|U| = |W| = m`) by `|Sample| / (b N (j-1))^t`. Squaring the binomial bound avoids real powers and yields a total bad-event fraction `≤ (1/2)^m`, whose sum over `m ≥ 4` is strictly less than `1`.
5. **Embedding & asymptotics**: Pushing the resulting 4-regular-free bipartite graph forward along an embedding `BV N k ↪ Fin n` preserves edge count and avoids two edge-disjoint cycles on the same vertex set. Choosing the maximal `k` with `2 * D i ≤ N` for all `i < k` yields `N * k ≥ (1/30) * n * log(log n)` for all sufficiently large `n`.

## Attribution & Upstream Reference

- **Formalized by**: Gemini Neon
- **Author / Maintainer**: 洪浩淼 (Hong Haomiao) (`@dumbjack`)
- **Original Paper**: L. Pyber, V. Rödl, and E. Szemerédi, *Dense graphs without 3-regular subgraphs*, J. Combin. Theory Ser. B **63** (1995), 41–54.
- **Upstream Statement Source**: [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures) (`FormalConjectures/ErdosProblems/585.lean`, commit `d3dbc6f0a6e87ee69238d653b045db30ca5a6c63`).

## Verification

Built and verified with `leanprover/lean4:v4.36.0` and Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`:

```bash
lake build Challenge Solution
```

- `Solution.lean`: 0 errors, 0 warnings, 0 `sorry`, no `import Challenge`.
- Axioms used by `Erdos585.erdos_585.variants.lower_bound`: `[propext, Classical.choice, Quot.sound]`.
- `pp.all` type and definition parity between `Challenge.lean` and `Solution.lean`: 0 diff.

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib

@[expose] public section

open SimpleGraph Filter

namespace Erdos585

/--
`G` contains two edge-disjoint cycles with the same vertex set: cycles `p` and `q` of `G` that
visit the same vertices and traverse no common edge.
-/
def HasTwoEdgeDisjointCyclesSameVertexSet {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ (u v : V) (p : G.Walk u u) (q : G.Walk v v), p.IsCycle ∧ q.IsCycle ∧
    {w | w ∈ p.support} = {w | w ∈ q.support} ∧ List.Disjoint p.edges q.edges

/--
Pyber, Rödl, and Szemerédi [PRS95] constructed such a graph with $\gg n\log\log n$ edges.

Their graphs have no $4$-regular subgraph, and two edge-disjoint cycles with the same vertex set
form a $4$-regular graph [CJMM24].
-/
theorem erdos_585.variants.lower_bound :
    ∃ c : ℝ, 0 < c ∧ ∀ᶠ n : ℕ in atTop, ∃ G : SimpleGraph (Fin n),
      ¬ HasTwoEdgeDisjointCyclesSameVertexSet G ∧
      c * (n : ℝ) * Real.log (Real.log n) ≤ G.edgeSet.ncard := by
  sorry

end Erdos585

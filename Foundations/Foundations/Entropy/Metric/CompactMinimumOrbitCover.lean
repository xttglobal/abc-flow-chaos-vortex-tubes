/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Dynamics.TopologicalEntropy.CoverEntropy
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Data.Fintype.EquivFin

/-! An exact minimum Bowen cover, enumerated by a positive finite alphabet.
Its cardinal is the existing Mathlib coverMincard, with no replacement entropy. -/
noncomputable section
open Set
namespace Foundations.Entropy.Metric
variable {X : Type*} [MetricSpace X] [CompactSpace X] [Nonempty X]

/-- Enumerate a minimum orbit cover at every time, including time zero. -/
theorem exists_compact_minimum_orbit_cover (T : X → X) (hT : Continuous T)
    (ρ : ℝ) (hρ : 0 < ρ) (n : ℕ) :
    ∃ (q : ℕ) (c : Fin (q+1) → X),
      ((q+1 : ℕ) : ℕ∞) = Dynamics.coverMincard T univ {p : X × X | dist p.1 p.2 < ρ} n ∧
      ∀ x, ∃ b, ∀ i : Fin n, dist (T^[i.val] x) (T^[i.val] (c b)) < ρ := by
  classical
  let U : Set (X × X) := {p | dist p.1 p.2 < ρ}
  have hfinite := Dynamics.coverMincard_finite_of_isCompact_uniformContinuous
    (T := T) isCompact_univ (CompactSpace.uniformContinuous_of_continuous hT)
      (_root_.Metric.dist_mem_uniformity hρ) n
  obtain ⟨s,hscover,hscard⟩ := (Dynamics.coverMincard_finite_iff T univ U n).mp hfinite
  have hsnonempty : s.Nonempty := hscover.nonempty Set.univ_nonempty
  obtain ⟨q,hq⟩ := Nat.exists_eq_succ_of_ne_zero (ne_of_gt (Finset.card_pos.mpr hsnonempty))
  let e : s ≃ Fin (q+1) := s.equivFinOfCardEq hq
  let c : Fin (q+1) → X := fun b => (e.symm b).val
  refine ⟨q,c,?_,?_⟩
  · simpa only [hq] using hscard
  · intro x
    obtain ⟨y,hy,hxy⟩ := hscover (mem_univ x)
    refine ⟨e ⟨y,hy⟩,?_⟩
    intro i
    have hd := Dynamics.mem_dynEntourage.mp hxy i.val i.isLt
    simpa [c,U,dist_comm] using hd

end Foundations.Entropy.Metric

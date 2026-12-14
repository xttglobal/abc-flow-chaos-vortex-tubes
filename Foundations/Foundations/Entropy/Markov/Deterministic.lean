/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Subshift

/-! Deterministic permutation chains as actual finite mixtures of integer orbits.

These explicit laws furnish the singleton, identity and period-two boundary
examples. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The complete integer orbit of a finite permutation. -/
def orbit (e : Equiv.Perm I) (i : I) (k : ℤ) : I := (e ^ k) i

@[simp] theorem orbit_zero (e : Equiv.Perm I) (i : I) : orbit e i 0 = i := by simp [orbit]

theorem orbit_succ (e : Equiv.Perm I) (i : I) (k : ℤ) :
    orbit e i (k+1) = e (orbit e i k) := by
  rw [show k+1=1+k by omega, orbit, zpow_add, zpow_one]
  rfl

/-- A two-sided deterministic path is completely determined by its central vertex. -/
theorem eq_orbit_of_step (e : Equiv.Perm I) (x : ℤ → I)
    (hx : ∀ k, x (k+1) = e (x k)) : x = orbit e (x 0) := by
  ext k
  induction k using Int.induction_on with
  | zero => simp
  | succ k ih => rw [hx, ih, orbit_succ]
  | pred k ih =>
    apply e.injective
    rw [← hx, sub_add_cancel, ih, ← orbit_succ, sub_add_cancel]

namespace Data
variable (D : Data I)

/-- The zeroth coordinate of the actual path law has the stationary finite law. -/
theorem initial_coordinate_law :
    D.pathLaw.map (fun x : ℤ → I => x 0) = D.initialLaw.toPMF.toMeasure := by
  apply Measure.ext_of_singleton
  intro i
  rw [Measure.map_apply (measurable_pi_apply _) (measurableSet_singleton _),
    PMF.toMeasure_apply_singleton _ _ (measurableSet_singleton _)]
  have he := D.pathLaw_cyl 0 0 (fun _ => i)
  simpa [cyl, blockWeight, Fin.forall_fin_one, initialLaw, FiniteLaw.ofWeights,
    PMF.ofFinset_apply, Set.preimage, Set.mem_singleton_iff] using he

/-- A permutation transition gives the actual orbit pushforward of the stationary initial law. -/
theorem pathLaw_deterministic (e : Equiv.Perm I)
    (hdet : ∀ i j, j ≠ e i → D.P i j = 0) :
    D.pathLaw = D.initialLaw.toPMF.toMeasure.map (orbit e) := by
  have ha := D.admissible_ae (fun i j => j = e i) hdet
  have he : (fun x : ℤ → I => orbit e (x 0)) =ᵐ[D.pathLaw] id := by
    filter_upwards [ha] with x hx
    exact (eq_orbit_of_step e x hx).symm
  have hm : D.pathLaw.map (fun x : ℤ → I => orbit e (x 0)) = D.pathLaw.map id :=
    Measure.map_congr he
  rw [Measure.map_id] at hm
  rw [← hm]
  change D.pathLaw.map (orbit e ∘ (fun x : ℤ → I => x 0)) = _
  rw [← Measure.map_map (measurable_of_finite (orbit e)) (measurable_pi_apply (0 : ℤ)),
    D.initial_coordinate_law]

end Data
end Foundations.Entropy.Markov

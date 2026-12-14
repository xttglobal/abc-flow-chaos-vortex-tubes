/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.Eigenspace.Zero

/-! # Algebraic simplicity from an eigenline and its dual

The maximal generalized eigenspace equals the eigenline
when a dual eigenfunctional does not vanish on that line. Actual characteristic
root multiplicity follows from its dimension, over an arbitrary field.
-/

namespace Foundations.Optimization
open Module

/-- An eigenline with a nonvanishing dual eigenfunctional is the whole
maximal generalized eigenspace, and its characteristic root has multiplicity one. -/
theorem simple_root_of_eigenline_and_dual {K V : Type*} [Field K] [AddCommGroup V]
    [Module K V] [FiniteDimensional K V] (F : Module.End K V) (μ : K) (r : V)
    (hr : r ≠ 0) (he : F r = μ • r)
    (hline : ∀ v, F v = μ • v → ∃ c : K, v = c • r)
    (φ : V →ₗ[K] K) (hφ : ∀ v, φ (F v) = μ * φ v) (hφr : φ r ≠ 0) :
    F.maxGenEigenspace μ = Submodule.span K {r} ∧
      Polynomial.rootMultiplicity μ F.charpoly = 1 := by
  let B := F - μ • 1
  have hB (v : V) : B v = F v - μ • v := rfl
  have hzero (v : V) : B v = 0 ↔ F v = μ • v := by rw [hB, sub_eq_zero]
  have hdual (v : V) : φ (B v) = 0 := by
    rw [hB, map_sub, map_smul, hφ]
    simp
  have hsquare (v : V) (h : B (B v) = 0) : B v = 0 := by
    obtain ⟨c, hc⟩ := hline (B v) ((hzero (B v)).mp h)
    have hh := hdual v
    rw [hc, map_smul] at hh
    have hc0 : c = 0 := (mul_eq_zero.mp hh).resolve_right hφr
    simpa [hc0] using hc
  have hpow : ∀ k : ℕ, ∀ v : V, (B ^ k) v = 0 → B v = 0 := by
    intro k
    induction k with
    | zero => intro v hv; simpa using congrArg B hv
    | succ k ih =>
      intro v hv
      apply hsquare
      apply ih
      simpa only [pow_succ, Module.End.mul_apply] using hv
  have hspace : F.maxGenEigenspace μ = Submodule.span K {r} := by
    ext v
    constructor
    · intro hv
      obtain ⟨k, hk⟩ := (Module.End.mem_maxGenEigenspace F μ v).mp hv
      obtain ⟨c, hc⟩ := hline v ((hzero v).mp (hpow k v hk))
      rw [hc]
      exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton r))
    · intro hv
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hv
      apply (Module.End.mem_maxGenEigenspace F μ _).mpr
      refine ⟨1, ?_⟩
      simp [B, he, map_smul, smul_comm μ c]
  refine ⟨hspace, ?_⟩
  rw [← LinearMap.finrank_maxGenEigenspace_eq, hspace]
  exact finrank_span_singleton hr
end Foundations.Optimization

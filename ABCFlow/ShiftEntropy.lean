/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Statements
import Mathlib.Dynamics.TopologicalEntropy.NetEntropy
import Mathlib.Dynamics.TopologicalEntropy.Semiconj
import Mathlib.Topology.UniformSpace.DiscreteUniformity
import Mathlib.Topology.UniformSpace.OfCompactT2
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# Entropy forced by the full two-symbol shift

At time n there are 2^n distinct words, whose dynamical balls for the
coordinate-zero entourage are disjoint. Their exponential growth gives
the `log 2` lower bound in mathlib's actual cover entropy. Uniformly
continuous semiconjugacies then transfer that bound to a compact source.
-/

namespace ABCFlow

open Set Dynamics ExpGrowth
open scoped Uniformity NNReal ENNReal

/-- The unique compatible uniformity on the finite discrete alphabet. -/
instance twoSymbolUniformSpace : UniformSpace (Fin 2) := uniformSpaceOfCompactR1

namespace ShiftEntropy

def symbolEntourage : Set (TwoShift × TwoShift) := {p | p.1 0 = p.2 0}

theorem symbolEntourage_mem : symbolEntourage ∈ 𝓤 TwoShift :=
  (Pi.uniformContinuous_proj (fun _ : ℤ => Fin 2) 0)
    (DiscreteUniformity.relId_mem_uniformity (Fin 2))

theorem shift_iterate (n : ℕ) (a : TwoShift) (k : ℤ) : (shift^[n] a) k = a (k + n) := by
  induction n generalizing k with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', shift, ih]
    congr 1
    omega

def extendWord {n : ℕ} (a : Fin n → Fin 2) : TwoShift := fun k =>
  if h : k.toNat < n ∧ 0 ≤ k then a ⟨k.toNat, h.1⟩ else 0

@[simp] theorem extendWord_apply {n : ℕ} (a : Fin n → Fin 2) (i : Fin n) :
    extendWord a (i : ℤ) = a i := by
  simp [extendWord, i.isLt]

theorem extendWord_injective (n : ℕ) : Function.Injective (@extendWord n) := by
  intro a b h
  apply funext
  intro i
  simpa only [extendWord_apply] using congrFun h (i : ℤ)

noncomputable def wordNet (n : ℕ) : Finset TwoShift := by
  classical
  exact Finset.univ.image (@extendWord n)

theorem wordNet_card (n : ℕ) : (wordNet n).card = 2 ^ n := by
  classical
  rw [wordNet, Finset.card_image_of_injective _ (extendWord_injective n)]
  simp

theorem wordNet_isDynNetIn (n : ℕ) :
    IsDynNetIn shift univ symbolEntourage n (wordNet n) := by
  classical
  refine ⟨subset_univ _, ?_⟩
  intro x hx y hy hxy
  simp only [wordNet, Finset.mem_coe] at hx hy
  obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hx
  obtain ⟨b, _, rfl⟩ := Finset.mem_image.mp hy
  simp only [Function.onFun]
  rw [Set.disjoint_left]
  intro z hza hzb
  apply hxy
  apply congrArg extendWord
  apply funext
  intro i
  have ha := (mem_ball_dynEntourage.mp hza) i.val i.isLt
  have hb := (mem_ball_dynEntourage.mp hzb) i.val i.isLt
  simp only [UniformSpace.ball, mem_preimage, symbolEntourage, mem_setOf_eq,
    shift_iterate, zero_add, extendWord_apply] at ha hb
  exact ha.trans hb.symm

theorem word_count_le (n : ℕ) :
    ((2 ^ n : ℕ) : ℕ∞) ≤ netMaxcard shift univ symbolEntourage n := by
  simpa only [wordNet_card] using (wordNet_isDynNetIn n).card_le_netMaxcard

end ShiftEntropy

theorem fullShift_entropy_lower :
    (Real.log 2 : EReal) ≤ coverEntropy shift univ := by
  have h : (Real.log 2 : EReal) ≤ netEntropyEntourage shift univ ShiftEntropy.symbolEntourage := by
    have hg := expGrowthSup_monotone (fun n => ENat.toENNReal_mono (ShiftEntropy.word_count_le n))
    have hlog : ENNReal.log (2 : ℝ≥0∞) = (Real.log 2 : EReal) := by
      simpa using ENNReal.log_ofReal_of_pos (by norm_num : (0 : ℝ) < 2)
    simpa [netEntropyEntourage, ENat.toENNReal_pow, expGrowthSup_pow, hlog] using! hg
  exact h.trans (netEntropyEntourage_le_coverEntropy shift univ ShiftEntropy.symbolEntourage_mem)

/-- Once the actual compact return dynamics admits the requested coding,
its entropy bound follows without an additional entropy assumption. -/
theorem entropy_lower_of_fullShift_factor {X : Type*} [UniformSpace X] [CompactSpace X]
    (T : X → X) (code : X → TwoShift) (hc : Continuous code)
    (hs : Function.Surjective code) (hsem : Function.Semiconj code T shift) :
    (Real.log 2 : EReal) ≤ coverEntropy T univ := by
  have h := coverEntropy_image_le_of_uniformContinuous hsem
    (CompactSpace.uniformContinuous_of_continuous hc) univ
  rw [image_univ, hs.range_eq] at h
  exact fullShift_entropy_lower.trans h

end ABCFlow

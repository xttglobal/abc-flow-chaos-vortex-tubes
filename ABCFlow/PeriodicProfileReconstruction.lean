/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.NormalizedProfileEnvelope
import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-! Reconstruct a global degree-one pair from a normalized interval profile.
The quotient glues the periodic displacement; all profile comparisons use the
same quotient representative. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NormalizedProfiles

variable {T : ℝ} [Fact (0 < T)]

def displacement (p : Profile T) (v : Set.Icc (0 : ℝ) T) : ℝ × ℝ :=
  p v - ((v : ℝ), 0)

def compatible (p : Profile T) : Prop :=
  displacement p (start (Fact.out : 0 < T).le) =
    displacement p (finish (Fact.out : 0 < T).le)

def reconstruct (p : Profile T) (u : ℝ) : ℝ × ℝ :=
  (u, 0) + AddCircle.liftIco T 0
    (Set.IccExtend (Fact.out : 0 < T).le (displacement p)) (u : AddCircle T)

theorem reconstruct_of_rep (p : Profile T) (u v : ℝ)
    (hv : v ∈ Set.Ico (0 : ℝ) T) (he : (v : AddCircle T) = (u : AddCircle T)) :
    reconstruct p u = (u, 0) + (p ⟨v, hv.1, hv.2.le⟩ - (v, 0)) := by
  unfold reconstruct
  rw [← he, AddCircle.liftIco_zero_coe_apply hv,
    Set.IccExtend_of_mem (Fact.out : 0 < T).le (displacement p) ⟨hv.1, hv.2.le⟩]
  rfl

theorem reconstruct_deck (p : Profile T) (u : ℝ) :
    reconstruct p (u + T) = reconstruct p u + (T, 0) := by
  unfold reconstruct
  rw [AddCircle.coe_add_period]
  ext <;> simp only [Prod.fst_add, Prod.snd_add] <;> ring

theorem envelope_compatible {p : Profile T} {m M : ℝ}
    (hp : p ∈ envelope (Fact.out : 0 < T).le m M) : compatible p := by
  apply Prod.ext
  · change (p (start (Fact.out : 0 < T).le)).1 - 0 =
      (p (finish (Fact.out : 0 < T).le)).1 - T
    rw [hp.1, hp.2.1]
    ring
  · change (p (start (Fact.out : 0 < T).le)).2 - 0 =
      (p (finish (Fact.out : 0 < T).le)).2 - 0
    rw [hp.2.2.1]

theorem reconstruct_restrict {p : Profile T} (hp : compatible p)
    (v : Set.Icc (0 : ℝ) T) : reconstruct p v = p v := by
  have hz := reconstruct_of_rep p 0 0 ⟨le_rfl, Fact.out⟩ rfl
  have hzero : reconstruct p 0 = p (start (Fact.out : 0 < T).le) := by
    simpa [start] using hz
  rcases lt_or_eq_of_le v.property.2 with hv | hv
  · rw [reconstruct_of_rep p v v ⟨v.property.1, hv⟩ rfl]
    abel
  · have hend : p (finish (Fact.out : 0 < T).le) =
        p (start (Fact.out : 0 < T).le) + (T, 0) := by
      change p (start (Fact.out : 0 < T).le) - (0, 0) =
        p (finish (Fact.out : 0 < T).le) - (T, 0) at hp
      have hh := congrArg (fun z : ℝ × ℝ => z + (T, 0)) hp
      simpa only [show (0, 0) = (0 : ℝ × ℝ) from rfl, sub_zero,
        sub_add_cancel] using hh.symm
    have he : v = finish (Fact.out : 0 < T).le := Subtype.ext hv
    rw [he]
    change reconstruct p T = p (finish (Fact.out : 0 < T).le)
    have hh := reconstruct_deck p 0
    simpa only [zero_add, hzero, hend] using hh

theorem reconstruct_continuous {p : Profile T} (hp : compatible p) :
    Continuous (reconstruct p) := by
  have hd : Continuous (displacement p) :=
    p.continuous.sub (continuous_subtype_val.prodMk continuous_const)
  have hc : Continuous (Set.IccExtend (Fact.out : 0 < T).le (displacement p)) :=
    continuous_IccExtend_iff.mpr hd
  have he : Set.IccExtend (Fact.out : 0 < T).le (displacement p) 0 =
      Set.IccExtend (Fact.out : 0 < T).le (displacement p) T := by
    rw [Set.IccExtend_of_mem (Fact.out : 0 < T).le _ ⟨le_rfl, (Fact.out : 0 < T).le⟩,
      Set.IccExtend_of_mem (Fact.out : 0 < T).le _ ⟨(Fact.out : 0 < T).le, le_rfl⟩]
    exact hp
  exact (continuous_id.prodMk continuous_const).add
    ((AddCircle.liftIco_zero_continuous he hc.continuousOn).comp
      (AddCircle.continuous_mk' T))

theorem reconstruct_bounds {p : Profile T} {m M : ℝ}
    (hp : p ∈ envelope (Fact.out : 0 < T).le m M) (u : ℝ) :
    m ≤ (reconstruct p u).2 ∧ (reconstruct p u).2 ≤ M ∧
      |(reconstruct p u).1 - u| ≤ T := by
  obtain ⟨v, hv, he⟩ := AddCircle.eq_coe_Ico (u : AddCircle T)
  rw [reconstruct_of_rep p u v hv he]
  have hb := envelope_values hp ⟨v, hv.1, hv.2.le⟩
  simp only [Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub,
    sub_zero, zero_add]
  refine ⟨hb.2.1, hb.2.2, abs_le.mpr ⟨?_, ?_⟩⟩ <;>
    linarith [hb.1.1, hb.1.2, hv.1, hv.2]

theorem reconstruct_profile_lipschitz (u : ℝ) :
    LipschitzWith 1 (fun p : Profile T => reconstruct p u) := by
  apply LipschitzWith.of_dist_le_mul
  intro p q
  obtain ⟨v, hv, he⟩ := AddCircle.eq_coe_Ico (u : AddCircle T)
  rw [reconstruct_of_rep p u v hv he, reconstruct_of_rep q u v hv he]
  simpa only [dist_add_left, dist_sub_right, NNReal.coe_one, one_mul] using
    (ContinuousMap.dist_apply_le_dist (f := p) (g := q) ⟨v, hv.1, hv.2.le⟩)

theorem reconstruct_joint_continuous :
    Continuous (fun z : {p : Profile T // compatible p} × ℝ =>
      reconstruct z.1.val z.2) := by
  apply continuous_prod_of_continuous_lipschitzWith _ 1
  · intro p
    exact reconstruct_continuous p.property
  · intro u
    apply LipschitzWith.of_dist_le_mul
    intro p q
    exact (reconstruct_profile_lipschitz u).dist_le_mul p.val q.val

end ABCFlow.NormalizedProfiles


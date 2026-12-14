/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CompactLipschitzProfiles
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-! A compact envelope of normalized angular/radial profiles. Its signed
lower angular slope is retained. This is an envelope, not a claim that
the selected analytic invariant family is already closed. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NormalizedProfiles

abbrev Profile (T : ℝ) := C(Set.Icc (0 : ℝ) T, ℝ × ℝ)

def start {T : ℝ} (hT : 0 ≤ T) : Set.Icc (0 : ℝ) T := ⟨0,le_rfl,hT⟩
def finish {T : ℝ} (hT : 0 ≤ T) : Set.Icc (0 : ℝ) T := ⟨T,hT,le_rfl⟩

def envelope {T : ℝ} (hT : 0 ≤ T) (m M : ℝ) : Set (Profile T) :=
  {p | (p (start hT)).1=0 ∧ (p (finish hT)).1=T ∧
    (p (start hT)).2=(p (finish hT)).2 ∧
    (∀ u, m≤(p u).2 ∧ (p u).2≤M) ∧
    LipschitzWith (3/2) p ∧
    (∀ u v : Set.Icc (0 : ℝ) T, u≤v → ((v : ℝ)-(u : ℝ))/2≤(p v).1-(p u).1) ∧
    LipschitzWith (1/2) (fun u => (p u).2)}

theorem envelope_closed {T : ℝ} (hT : 0 ≤ T) (m M : ℝ) :
    IsClosed (envelope hT m M) := by
  have hzero : IsClosed {p : Profile T | (p (start hT)).1=0} :=
    isClosed_eq (continuous_eval_const (start hT)).fst continuous_const
  have hend : IsClosed {p : Profile T | (p (finish hT)).1=T} :=
    isClosed_eq (continuous_eval_const (finish hT)).fst continuous_const
  have hradEnd : IsClosed {p : Profile T | (p (start hT)).2=(p (finish hT)).2} :=
    isClosed_eq (continuous_eval_const (start hT)).snd (continuous_eval_const (finish hT)).snd
  have hrad : IsClosed {p : Profile T | ∀ u, m≤(p u).2 ∧ (p u).2≤M} := by
    simp only [Set.setOf_forall]
    apply isClosed_iInter
    intro u
    have hl : IsClosed {p : Profile T | m≤(p u).2} :=
      isClosed_le continuous_const (continuous_eval_const u).snd
    have hu : IsClosed {p : Profile T | (p u).2≤M} :=
      isClosed_le (continuous_eval_const u).snd continuous_const
    exact hl.inter hu
  have hLip : IsClosed {p : Profile T | LipschitzWith (3/2) p} :=
    (isClosed_setOf_lipschitzWith (3/2)).preimage continuous_coeFun
  have hlower : IsClosed {p : Profile T |
      ∀ u v : Set.Icc (0 : ℝ) T, u≤v → ((v : ℝ)-(u : ℝ))/2≤(p v).1-(p u).1} := by
    simp only [Set.setOf_forall]
    exact isClosed_iInter (fun u => isClosed_iInter (fun v => isClosed_iInter (fun _ =>
      isClosed_le continuous_const
        ((continuous_eval_const v).fst.sub (continuous_eval_const u).fst))))
  have hradLip : IsClosed {p : Profile T | LipschitzWith (1/2) (fun u => (p u).2)} :=
    (isClosed_setOf_lipschitzWith (1/2)).preimage
      (continuous_pi (fun u => (continuous_eval_const u).snd))
  exact hzero.inter (hend.inter (hradEnd.inter (hrad.inter (hLip.inter (hlower.inter hradLip)))))

theorem envelope_values {T m M : ℝ} {hT : 0 ≤ T} {p : Profile T}
    (hp : p∈envelope hT m M) (u : Set.Icc (0 : ℝ) T) :
    p u∈Set.Icc (0 : ℝ) T ×ˢ Set.Icc m M := by
  have hlo := hp.2.2.2.2.2.1 (start hT) u u.property.1
  have hhi := hp.2.2.2.2.2.1 u (finish hT) u.property.2
  have hz := hp.1
  have hend := hp.2.1
  change ((u : ℝ)-0)/2≤(p u).1-(p (start hT)).1 at hlo
  change (T-(u : ℝ))/2≤(p (finish hT)).1-(p u).1 at hhi
  refine ⟨⟨?_,?_⟩,hp.2.2.2.1 u⟩
  · linarith [u.property.1]
  · linarith [u.property.2]

theorem envelope_compact {T : ℝ} (hT : 0 ≤ T) (m M : ℝ) :
    IsCompact (envelope hT m M) := by
  exact ProfileCompactness.compact_closed_lipschitz_family
    (Set.Icc (0 : ℝ) T ×ˢ Set.Icc m M) (isCompact_Icc.prod isCompact_Icc)
    (envelope hT m M) (envelope_closed hT m M) (3/2)
    (fun _ hp u => envelope_values hp u) (fun _ hp => hp.2.2.2.2.1)

theorem closure_subset_envelope {T m M : ℝ} {hT : 0 ≤ T} {A : Set (Profile T)}
    (hA : A⊆envelope hT m M) : closure A⊆envelope hT m M :=
  closure_minimal hA (envelope_closed hT m M)

theorem compact_closure_of_subset_envelope {T m M : ℝ} {hT : 0 ≤ T}
    {A : Set (Profile T)} (hA : A⊆envelope hT m M) : IsCompact (closure A) :=
  (envelope_compact hT m M).of_isClosed_subset isClosed_closure (closure_subset_envelope hA)

end ABCFlow.NormalizedProfiles


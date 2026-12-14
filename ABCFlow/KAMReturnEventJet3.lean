/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnJetCoordinates
import ABCFlow.LocalJetComposition

/-! Triangular identification of the actual time and return-map derivatives.
The input analytic functions and their neighborhood return equation are preserved.
No displayed return-jet premise or numerical higher derivative is assumed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.ReturnEventJet
open Filter
open scoped Topology ContDiff

def endpoint (c : Core) (T : ℝ) (m : Plane) : Space := fixedTimeSource c T m
def velocity (c : Core) (T : ℝ) (m : Plane) : Space := scaledField (endpoint c T m)
def speed (c : Core) (T : ℝ) (m : Plane) : ℝ := normal c (velocity c T m)
def source1 (c : Core) (T : ℝ) (m u : Plane) : Space := fderiv ℝ (fixedTimeSource c T) m u
def source2 (c : Core) (T : ℝ) (m u v : Plane) : Space :=
  iteratedFDeriv ℝ 2 (fixedTimeSource c T) m ![u,v]
def source3 (c : Core) (T : ℝ) (m w u v : Plane) : Space :=
  iteratedFDeriv ℝ 3 (fixedTimeSource c T) m ![w,u,v]
def joint2 (c : Core) (T : ℝ) (m : Plane) (p q : ℝ × Space) : Space :=
  iteratedFDeriv ℝ 2 (fun z : ℝ × Space => scaledFlow z.1 z.2) (0,endpoint c T m) ![p,q]
def joint3 (c : Core) (T : ℝ) (m : Plane) (p q r : ℝ × Space) : Space :=
  iteratedFDeriv ℝ 3 (fun z : ℝ × Space => scaledFlow z.1 z.2) (0,endpoint c T m) ![p,q,r]

def time1 (c : Core) (T : ℝ) (m u : Plane) : ℝ := -normal c (source1 c T m u) / speed c T m
def graph1 (c : Core) (T : ℝ) (m u : Plane) : ℝ × Space := (time1 c T m u, source1 c T m u)
def remainder2 (c : Core) (T : ℝ) (m u v : Plane) : Space :=
  source2 c T m u v + joint2 c T m (graph1 c T m u) (graph1 c T m v)
def time2 (c : Core) (T : ℝ) (m u v : Plane) : ℝ :=
  -normal c (remainder2 c T m u v) / speed c T m
def graph2 (c : Core) (T : ℝ) (m u v : Plane) : ℝ × Space :=
  (time2 c T m u v, source2 c T m u v)
def remainder3 (c : Core) (T : ℝ) (m w u v : Plane) : Space :=
  source3 c T m w u v + joint3 c T m (graph1 c T m w) (graph1 c T m u) (graph1 c T m v) +
  joint2 c T m (graph2 c T m w u) (graph1 c T m v) +
  joint2 c T m (graph1 c T m u) (graph2 c T m w v) +
  joint2 c T m (graph1 c T m w) (graph2 c T m u v)
def time3 (c : Core) (T : ℝ) (m w u v : Plane) : ℝ :=
  -normal c (remainder3 c T m w u v) / speed c T m

theorem shiftedGraph_first (c : Core) (T : ℝ) (τ : Plane → ℝ) (m u : Plane)
    (hτ : AnalyticAt ℝ τ m) :
    fderiv ℝ (shiftedEventGraph c T τ) m u = (fderiv ℝ τ m u, source1 c T m u) := by
  simpa only [iteratedFDeriv_one_apply, Matrix.cons_val_zero, source1] using
    shiftedEventGraph_iterated c T τ m 1 (by decide) hτ.contDiffAt ![u]

theorem endpoint_chain (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m : Plane)
    (n : ℕ) (hn : n ≠ 0) (hP : ContDiffAt ℝ n P m) (he : ReturnEquation c τ P m)
    (d : Fin n → Plane) :
    sectionLinear c (iteratedFDeriv ℝ n P m d) =
      iteratedFDeriv ℝ n ((fun q : ℝ × Space => scaledFlow q.1 q.2) ∘
        shiftedEventGraph c T τ) m d := by
  have hh := ((returnEquation_shifted c T τ P m he).iteratedFDeriv ℝ n).eq_of_nhds
  have hv := congrArg (fun L => L d) hh
  rw [returnEndpoint_iterated c P m n hn hP d] at hv
  exact hv

theorem solve_normal (c : Core) (f R z : Space) (a : ℝ)
    (hs : normal c f ≠ 0) (hz : normal c z = 0) (he : z = R + a • f) :
    a = -normal c R / normal c f := by
  apply (eq_div_iff hs).2
  have hh := congrArg (normal c) he
  rw [hz, map_add, map_smul] at hh
  change 0 = normal c R + a * normal c f at hh
  linarith

theorem first_equation (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m u : Plane)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) :
    sectionLinear c (fderiv ℝ P m u) = source1 c T m u + (fderiv ℝ τ m u) • velocity c T m := by
  have hh := endpoint_chain c T τ P m 1 (by decide) hP.contDiffAt he ![u]
  simp only [iteratedFDeriv_one_apply, Matrix.cons_val_zero] at hh
  have hG := (shiftedEventGraph_contDiffAt c T τ m 1 hτ.contDiffAt).differentiableAt (by simp)
  have hF := (scaledFlow_analyticAt_joint (shiftedEventGraph c T τ m).1
    (shiftedEventGraph c T τ m).2).differentiableAt
  rw [hh, fderiv_comp m hF hG, ContinuousLinearMap.comp_apply,
    shiftedEventGraph_at c T τ m hT, shiftedGraph_first c T τ m u hτ,
    scaledFlow_joint_fderiv_zero]
  exact add_comm _ _

theorem first_identification (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m u : Plane)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    fderiv ℝ τ m u = time1 c T m u ∧
    sectionLinear c (fderiv ℝ P m u) = source1 c T m u + time1 c T m u • velocity c T m := by
  have h := first_equation c T τ P m u hτ hP hT he
  have ht := solve_normal c (velocity c T m) (source1 c T m u)
    (sectionLinear c (fderiv ℝ P m u)) (fderiv ℝ τ m u) hs (normal_sectionLinear c _) h
  change fderiv ℝ τ m u = time1 c T m u at ht
  exact ⟨ht, ht ▸ h⟩

theorem shiftedGraph_first_identified (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (m u : Plane) (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    fderiv ℝ (shiftedEventGraph c T τ) m u = graph1 c T m u := by
  rw [shiftedGraph_first c T τ m u hτ, (first_identification c T τ P m u hτ hP hT he hs).1]
  rfl

theorem second_equation (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m u v : Plane)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    sectionLinear c (iteratedFDeriv ℝ 2 P m ![u,v]) = remainder2 c T m u v +
      (iteratedFDeriv ℝ 2 τ m ![u,v]) • velocity c T m := by
  rw [endpoint_chain c T τ P m 2 (by decide) hP.contDiffAt he]
  have hG := shiftedEventGraph_contDiffAt c T τ m 2 hτ.contDiffAt
  have hF : ContDiffAt ℝ 2 (fun q : ℝ × Space => scaledFlow q.1 q.2) (shiftedEventGraph c T τ m) :=
    (scaledFlow_analyticAt_joint _ _).contDiffAt
  rw [LocalJet.iterated_second_comp hF hG,
    shiftedGraph_first_identified c T τ P m u hτ hP hT he hs,
    shiftedGraph_first_identified c T τ P m v hτ hP hT he hs,
    shiftedEventGraph_iterated c T τ m 2 (by decide) hτ.contDiffAt,
    shiftedEventGraph_at c T τ m hT, scaledFlow_joint_fderiv_zero]
  change joint2 c T m (graph1 c T m u) (graph1 c T m v) +
    ((iteratedFDeriv ℝ 2 τ m ![u,v]) • velocity c T m + source2 c T m u v) = _
  unfold remainder2
  abel

theorem second_identification (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m u v : Plane)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    iteratedFDeriv ℝ 2 τ m ![u,v] = time2 c T m u v ∧
    sectionLinear c (iteratedFDeriv ℝ 2 P m ![u,v]) =
      remainder2 c T m u v + time2 c T m u v • velocity c T m := by
  have h := second_equation c T τ P m u v hτ hP hT he hs
  have ht := solve_normal c (velocity c T m) (remainder2 c T m u v)
    (sectionLinear c (iteratedFDeriv ℝ 2 P m ![u,v])) (iteratedFDeriv ℝ 2 τ m ![u,v])
    hs (normal_sectionLinear c _) h
  change iteratedFDeriv ℝ 2 τ m ![u,v] = time2 c T m u v at ht
  exact ⟨ht, ht ▸ h⟩

theorem shiftedGraph_second_identified (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (m u v : Plane) (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    iteratedFDeriv ℝ 2 (shiftedEventGraph c T τ) m ![u,v] = graph2 c T m u v := by
  rw [shiftedEventGraph_iterated c T τ m 2 (by decide) hτ.contDiffAt,
    (second_identification c T τ P m u v hτ hP hT he hs).1]
  rfl

theorem third_equation (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m w u v : Plane)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    sectionLinear c (iteratedFDeriv ℝ 3 P m ![w,u,v]) = remainder3 c T m w u v +
      (iteratedFDeriv ℝ 3 τ m ![w,u,v]) • velocity c T m := by
  rw [endpoint_chain c T τ P m 3 (by decide) hP.contDiffAt he]
  have hG := shiftedEventGraph_contDiffAt c T τ m 3 hτ.contDiffAt
  have hF : ContDiffAt ℝ 3 (fun q : ℝ × Space => scaledFlow q.1 q.2) (shiftedEventGraph c T τ m) :=
    (scaledFlow_analyticAt_joint _ _).contDiffAt
  rw [LocalJet.iterated_third_comp hF hG,
    shiftedGraph_first_identified c T τ P m w hτ hP hT he hs,
    shiftedGraph_first_identified c T τ P m u hτ hP hT he hs,
    shiftedGraph_first_identified c T τ P m v hτ hP hT he hs,
    shiftedGraph_second_identified c T τ P m w u hτ hP hT he hs,
    shiftedGraph_second_identified c T τ P m w v hτ hP hT he hs,
    shiftedGraph_second_identified c T τ P m u v hτ hP hT he hs,
    shiftedEventGraph_iterated c T τ m 3 (by decide) hτ.contDiffAt,
    shiftedEventGraph_at c T τ m hT, scaledFlow_joint_fderiv_zero]
  change joint3 c T m (graph1 c T m w) (graph1 c T m u) (graph1 c T m v) +
    joint2 c T m (graph2 c T m w u) (graph1 c T m v) +
    joint2 c T m (graph1 c T m u) (graph2 c T m w v) +
    joint2 c T m (graph1 c T m w) (graph2 c T m u v) +
    ((iteratedFDeriv ℝ 3 τ m ![w,u,v]) • velocity c T m + source3 c T m w u v) = _
  unfold remainder3
  abel

theorem third_identification (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m w u v : Plane)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    iteratedFDeriv ℝ 3 τ m ![w,u,v] = time3 c T m w u v ∧
    sectionLinear c (iteratedFDeriv ℝ 3 P m ![w,u,v]) =
      remainder3 c T m w u v + time3 c T m w u v • velocity c T m := by
  have h := third_equation c T τ P m w u v hτ hP hT he hs
  have ht := solve_normal c (velocity c T m) (remainder3 c T m w u v)
    (sectionLinear c (iteratedFDeriv ℝ 3 P m ![w,u,v])) (iteratedFDeriv ℝ 3 τ m ![w,u,v])
    hs (normal_sectionLinear c _) h
  change iteratedFDeriv ℝ 3 τ m ![w,u,v] = time3 c T m w u v at ht
  exact ⟨ht, ht ▸ h⟩

theorem return_third (c : Core) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane) (m w u v : Plane)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m) (hT : τ m = T)
    (he : ReturnEquation c τ P m) (hs : speed c T m ≠ 0) :
    iteratedFDeriv ℝ 3 P m ![w,u,v] = sectionCoordinates c
      (remainder3 c T m w u v + time3 c T m w u v • velocity c T m) := by
  have h := congrArg (sectionCoordinates c) (third_identification c T τ P m w u v hτ hP hT he hs).2
  simpa only [sectionCoordinates_sectionLinear] using h

end ABCFlow.KAM.ReturnEventJet


/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMStraighteningInverse
import ABCFlow.KAMNormalizedAreaReturn

/-! One retained local chart from the actual normal-form map to the stored
return section, with an explicit analytic left inverse on a common open set. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow.KAM
open OrientedEllipticBasis

namespace AnalyticAreaReturnNeighborhood
variable {c : Core} {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood c m T)

def normalFormAreaChart (z : ℂ) (H : ℂ → ℂ) (w : ℂ) : Plane :=
  straighten c (m 0) m + inverseCoordinateCLM N.areaDerivativeMatrix z (H w)

def normalFormSectionChart (z : ℂ) (H : ℂ → ℂ) (w : ℂ) : Plane :=
  N.straightening.symm (N.normalFormAreaChart z H w)

def normalFormSectionInverse (z : ℂ) (I : ℂ → ℂ) (p : Plane) : ℂ :=
  I (coordinateCLM N.areaDerivativeMatrix z (N.straightening p-straighten c (m 0) m))

theorem normalFormAreaChart_zero (z : ℂ) {H : ℂ → ℂ} (hH : H 0=0) :
    N.normalFormAreaChart z H 0=straighten c (m 0) m := by
  simp only [normalFormAreaChart,hH,map_zero,add_zero]

theorem normalFormAreaChart_analytic (z : ℂ) {H : ℂ → ℂ} {w : ℂ}
    (hH : AnalyticAt ℝ H w) : AnalyticAt ℝ (N.normalFormAreaChart z H) w :=
  analyticAt_const.add (((inverseCoordinateCLM N.areaDerivativeMatrix z).analyticAt _).fun_comp hH)

theorem normalFormSectionChart_zero (z : ℂ) {H : ℂ → ℂ} (hH : H 0=0) :
    N.normalFormSectionChart z H 0=m := by
  unfold normalFormSectionChart
  rw [N.normalFormAreaChart_zero z hH,N.straightening_inverse_at_core]

theorem normalizedAreaReturn_uncenter (z : ℂ) (hσ : 0 < sigma N.areaDerivativeMatrix z) (w : ℂ) :
    straighten c (m 0) m +
      inverseCoordinateCLM N.areaDerivativeMatrix z (N.normalizedAreaReturn z w) =
      N.areaReturn (straighten c (m 0) m+inverseCoordinateCLM N.areaDerivativeMatrix z w) := by
  unfold normalizedAreaReturn
  rw [inverseCoordinateCLM_coordinate _ _ hσ]
  unfold centeredAreaReturn
  abel

theorem normalFormSectionChart_analytic (z : ℂ) {H : ℂ → ℂ} {w : ℂ}
    (hH : AnalyticAt ℝ H w)
    (hS : AnalyticAt ℝ N.straightening.symm (N.normalFormAreaChart z H w)) :
    AnalyticAt ℝ (N.normalFormSectionChart z H) w :=
  hS.fun_comp (N.normalFormAreaChart_analytic z hH)

theorem normalFormSectionChart_mem_source (z : ℂ) (H : ℂ → ℂ) {w : ℂ}
    (hw : N.normalFormAreaChart z H w ∈ N.domain) :
    N.normalFormSectionChart z H w ∈ N.straightening.source :=
  N.straightening.map_target (N.domain_straightening hw)

theorem normalFormSectionChart_coordinate (z : ℂ) (hσ : 0 < sigma N.areaDerivativeMatrix z)
    (H : ℂ → ℂ) {w : ℂ} (hw : N.normalFormAreaChart z H w ∈ N.domain) :
    coordinateCLM N.areaDerivativeMatrix z
      (N.straightening (N.normalFormSectionChart z H w)-straighten c (m 0) m)=H w := by
  unfold normalFormSectionChart
  rw [N.straightening.right_inv (N.domain_straightening hw)]
  unfold normalFormAreaChart
  rw [add_sub_cancel_left,coordinateCLM_inverse _ _ hσ]

theorem normalFormSectionChart_left_inverse (z : ℂ) (hσ : 0 < sigma N.areaDerivativeMatrix z)
    {H I : ℂ → ℂ} {w : ℂ} (hw : N.normalFormAreaChart z H w ∈ N.domain)
    (hi : I (H w)=w) :
    N.normalFormSectionInverse z I (N.normalFormSectionChart z H w)=w := by
  unfold normalFormSectionInverse
  rw [N.normalFormSectionChart_coordinate z hσ H hw]
  exact hi

theorem normalFormSectionInverse_analytic (z : ℂ) (hσ : 0 < sigma N.areaDerivativeMatrix z)
    {H I : ℂ → ℂ} {w : ℂ} (hw : N.normalFormAreaChart z H w ∈ N.domain)
    (hi : AnalyticAt ℝ I (H w)) :
    AnalyticAt ℝ (N.normalFormSectionInverse z I) (N.normalFormSectionChart z H w) := by
  have hc : AnalyticAt ℝ (fun p : Plane => coordinateCLM N.areaDerivativeMatrix z
      (N.straightening p-straighten c (m 0) m)) (N.normalFormSectionChart z H w) :=
    ((coordinateCLM N.areaDerivativeMatrix z).analyticAt _).fun_comp
      ((N.straightening_analytic (N.normalFormSectionChart z H w)).sub analyticAt_const)
  exact hi.fun_comp_of_eq hc (N.normalFormSectionChart_coordinate z hσ H hw)

theorem normalFormSectionChart_conjugacy (z : ℂ) (hσ : 0 < sigma N.areaDerivativeMatrix z)
    {H K : ℂ → ℂ} {w : ℂ} (hw : N.normalFormAreaChart z H w ∈ N.domain)
    (hc : H (K w)=N.normalizedAreaReturn z (H w)) :
    N.returnMap (N.normalFormSectionChart z H w)=N.normalFormSectionChart z H (K w) := by
  have hb : N.normalFormAreaChart z H (K w)=N.areaReturn (N.normalFormAreaChart z H w) := by
    unfold normalFormAreaChart
    rw [hc,N.normalizedAreaReturn_uncenter z hσ]
  change N.returnMap (N.straightening.symm (N.normalFormAreaChart z H w))=
    N.straightening.symm (N.normalFormAreaChart z H (K w))
  rw [hb]
  exact (N.inverse_chart_return hw).symm

end AnalyticAreaReturnNeighborhood

structure NormalFormChartNeighborhood {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) (H I K : ℂ → ℂ) where
  domain : Set ℂ
  isOpen : IsOpen domain
  zero_mem : (0 : ℂ) ∈ domain
  orientation : 0 < sigma N.areaDerivativeMatrix z
  change_zero : H 0=0
  area_mem : ∀ w ∈ domain, N.normalFormAreaChart z H w ∈ N.domain
  change_analytic : ∀ w ∈ domain, AnalyticAt ℝ H w
  inverse_change_analytic : ∀ w ∈ domain, AnalyticAt ℝ I (H w)
  change_left_inverse : ∀ w ∈ domain, I (H w)=w
  section_analytic : ∀ w ∈ domain, AnalyticAt ℝ (N.normalFormSectionChart z H) w
  inverse_section_analytic : ∀ w ∈ domain,
    AnalyticAt ℝ (N.normalFormSectionInverse z I) (N.normalFormSectionChart z H w)
  left_inverse : ∀ w ∈ domain, N.normalFormSectionInverse z I (N.normalFormSectionChart z H w)=w
  conjugacy : ∀ w ∈ domain,
    N.returnMap (N.normalFormSectionChart z H w)=N.normalFormSectionChart z H (K w)

theorem normalFormChartNeighborhood_exists {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c)
    (z : ℂ) (hσ : 0 < sigma N.areaDerivativeMatrix z) {H I K : ℂ → ℂ}
    (hHa : AnalyticAt ℝ H 0) (hH0 : H 0=0) (hIa : AnalyticAt ℝ I 0)
    (hleft : ∀ᶠ w in 𝓝 (0 : ℂ), I (H w)=w)
    (hconj : ∀ᶠ w in 𝓝 (0 : ℂ), H (K w)=N.normalizedAreaReturn z (H w)) :
    Nonempty (NormalFormChartNeighborhood N z H I K) := by
  have hHt : Tendsto H (𝓝 (0 : ℂ)) (𝓝 (0 : ℂ)) := by
    simpa only [ContinuousAt,hH0] using hHa.continuousAt
  have hBt : Tendsto (N.normalFormAreaChart z H) (𝓝 (0 : ℂ))
      (𝓝 (straighten c (m 0) m)) := by
    simpa only [ContinuousAt,N.normalFormAreaChart_zero z hH0] using
      (N.normalFormAreaChart_analytic z hHa).continuousAt
  have hn : ∀ᶠ w in 𝓝 (0 : ℂ),
      N.normalFormAreaChart z H w ∈ N.domain ∧ AnalyticAt ℝ H w ∧
      AnalyticAt ℝ I (H w) ∧ AnalyticAt ℝ N.straightening.symm (N.normalFormAreaChart z H w) ∧
      I (H w)=w ∧ H (K w)=N.normalizedAreaReturn z (H w) := by
    filter_upwards [hBt.eventually (N.domain_open.mem_nhds N.core_in_domain),
      hHa.eventually_analyticAt,hHt.eventually hIa.eventually_analyticAt,
      hBt.eventually (N.straightening_inverse_analytic hm).eventually_analyticAt,hleft,hconj]
      with w hw hH hI hS hi hc
    exact ⟨hw,hH,hI,hS,hi,hc⟩
  obtain ⟨U,hU,hUo,hU0⟩ := eventually_nhds_iff.mp hn
  refine ⟨{
    domain := U
    isOpen := hUo
    zero_mem := hU0
    orientation := hσ
    change_zero := hH0
    area_mem := fun w hw => (hU w hw).1
    change_analytic := fun w hw => (hU w hw).2.1
    inverse_change_analytic := fun w hw => (hU w hw).2.2.1
    change_left_inverse := fun w hw => (hU w hw).2.2.2.2.1
    section_analytic := fun w hw => N.normalFormSectionChart_analytic z
      (hU w hw).2.1 (hU w hw).2.2.2.1
    inverse_section_analytic := fun w hw => N.normalFormSectionInverse_analytic z hσ
      (hU w hw).1 (hU w hw).2.2.1
    left_inverse := fun w hw => N.normalFormSectionChart_left_inverse z hσ
      (hU w hw).1 (hU w hw).2.2.2.2.1
    conjugacy := fun w hw => N.normalFormSectionChart_conjugacy z hσ
      (hU w hw).1 (hU w hw).2.2.2.2.2 }⟩

theorem NormalFormChartNeighborhood.section_injOn {c : Core} {m : Plane} {T : ℝ}
    {N : AnalyticAreaReturnNeighborhood c m T} {z : ℂ} {H I K : ℂ → ℂ}
    (C : NormalFormChartNeighborhood N z H I K) :
    InjOn (N.normalFormSectionChart z H) C.domain := by
  intro x hx y hy he
  calc
    x = N.normalFormSectionInverse z I (N.normalFormSectionChart z H x) := (C.left_inverse x hx).symm
    _ = N.normalFormSectionInverse z I (N.normalFormSectionChart z H y) := congrArg _ he
    _ = y := C.left_inverse y hy

end ABCFlow.KAM


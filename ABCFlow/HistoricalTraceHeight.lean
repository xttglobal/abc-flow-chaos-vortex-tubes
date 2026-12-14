/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalHeightTools
import ABCFlow.HistoricalCrossingDomains
import ABCFlow.SourceQuarters

/-! Read-only scalar consequences of already accepted moving-frame traces.
No numerical step or trajectory is recertified here. -/
set_option autoImplicit false
namespace ABCFlow.HistoricalTraceHeight
open Set

def coordinateBox (D : QuadraticDoubleton) (i : Fin 3) : RationalInterval :=
  (((RationalInterval.point (D.center i)).add
    (RationalInterval.sum Finset.univ (fun j =>
      (RationalInterval.point (D.linearFrame j i)).mul (D.parameters j)))).add
    (RationalInterval.sum Finset.univ (fun j =>
      (RationalInterval.point (D.quadraticFrame j i)).mul
        (QuadraticDoubleton.monomialBox D.parameters j)))).add
    (RationalInterval.sum Finset.univ (fun j =>
      (RationalInterval.point (D.remainderFrame j i)).mul (D.remainderBox j)))

theorem coordinateBox_mem {D : QuadraticDoubleton} {ξ : Fin 2 → ℝ} {x : Space}
    (hx : D.MemAt ξ x) (i : Fin 3) : x i ∈ coordinateBox D i := by
  obtain ⟨hξ,η,hη,rfl⟩ := hx
  have h1 := RationalInterval.sum_mem Finset.univ _
    (fun j => (D.linearFrame j i:ℝ)*ξ j)
    (fun j _ => RationalInterval.mul_mem (RationalInterval.mem_point _) (hξ j))
  have h2 := RationalInterval.sum_mem Finset.univ _
    (fun j => (D.quadraticFrame j i:ℝ)*QuadraticDoubleton.monomials ξ j)
    (fun j _ => RationalInterval.mul_mem (RationalInterval.mem_point _)
      (QuadraticDoubleton.monomials_mem hξ j))
  have h3 := RationalInterval.sum_mem Finset.univ _
    (fun j => (D.remainderFrame j i:ℝ)*η j)
    (fun j _ => RationalInterval.mul_mem (RationalInterval.mem_point _) (hη j))
  have hh := RationalInterval.add_mem
    (RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.mem_point (D.center i)) h1) h2) h3
  convert! hh using 1
  simp [QuadraticDoubleton.point,affineCombination,rationalVector,Pi.add_apply,
    Finset.sum_apply,smul_eq_mul,mul_comm]

def lowerCheck (cs : List QuadraticStepCertificate) (L : ℚ) : Bool :=
  cs.all (fun c => decide (L ≤ (c.tubeBox 2).lo))

def upperCheck (cs : List QuadraticStepCertificate) (H : ℚ) : Bool :=
  cs.all (fun c => decide ((c.tubeBox 2).hi ≤ H))

theorem trace_upper (D : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (hc : QuadraticTrace.check D cs = true) (hne : cs ≠ []) {H : ℚ}
    (hH : upperCheck cs H = true) {ξ : Fin 2 → ℝ} {x : Space} (hx : D.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Icc 0 (QuadraticTrace.elapsed cs:ℝ)) :
    coverFlow t x 2 ≤ (H:ℝ) := by
  obtain ⟨c,hc',hP⟩ := QuadraticTrace.exists_tube D cs hc hne hx ht
  have hb : (c.tubeBox 2).hi ≤ H := of_decide_eq_true (List.all_eq_true.mp hH c hc')
  exact (hP 2).2.trans (Rat.cast_le.mpr hb)

theorem tail_lower (D : QuadraticDoubleton) (c : QuadraticStepCertificate)
    (cs : List QuadraticStepCertificate)
    (hc : QuadraticTrace.check D (c::cs) = true) {L : ℚ}
    (hL : lowerCheck cs L = true) {ξ : Fin 2 → ℝ} {x : Space} (hx : D.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Ioc (c.base.position.time:ℝ) (QuadraticTrace.elapsed (c::cs):ℝ)) :
    (L:ℝ) ≤ coverFlow t x 2 := by
  have hcs := hc
  simp only [QuadraticTrace.check_cons,Bool.and_eq_true] at hcs
  have hD : D=c.input := of_decide_eq_true hcs.1
  rw [hD] at hx
  have hout := c.sound hcs.2.1 hx
  have hne : cs ≠ [] := by
    intro h
    subst cs
    simp only [QuadraticTrace.elapsed_cons,QuadraticTrace.elapsed_nil,add_zero] at ht
    exact (not_lt_of_ge ht.2) ht.1
  have htime : t-(c.base.position.time:ℝ) ∈ Icc 0 (QuadraticTrace.elapsed cs:ℝ) := by
    have hh := ht.2
    rw [QuadraticTrace.elapsed_cons,Rat.cast_add] at hh
    exact ⟨by linarith [ht.1],by linarith⟩
  obtain ⟨a,ha,hP⟩ := QuadraticTrace.exists_tube c.output cs hcs.2.2 hne hout htime
  have hb : L ≤ (a.tubeBox 2).lo := of_decide_eq_true (List.all_eq_true.mp hL a ha)
  have hh := (Rat.cast_le.mpr hb).trans (hP 2).1
  simpa only [← Flow.map_add,sub_add_cancel] using hh

theorem endpoint_mem (D : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (hc : QuadraticTrace.check D cs = true) {ξ : Fin 2 → ℝ} {x : Space} (hx : D.MemAt ξ x) :
    coverFlow (QuadraticTrace.elapsed cs:ℝ) x 2 ∈
      coordinateBox (QuadraticTrace.finish D cs) 2 :=
  coordinateBox_mem (QuadraticTrace.sound D cs hc hx) 2

def firstTime : List QuadraticStepCertificate → ℚ
  | [] => 0
  | c::_ => c.base.position.time

theorem tail_lower_list (D : QuadraticDoubleton) (cs : List QuadraticStepCertificate)
    (hc : QuadraticTrace.check D cs = true) {L : ℚ}
    (hL : lowerCheck cs.tail L = true) {ξ : Fin 2 → ℝ} {x : Space} (hx : D.MemAt ξ x)
    {t : ℝ} (ht : t ∈ Ioc (firstTime cs:ℝ) (QuadraticTrace.elapsed cs:ℝ)) :
    (L:ℝ) ≤ coverFlow t x 2 := by
  cases cs with
  | nil => exact ((not_lt_of_ge ht.2) ht.1).elim
  | cons c cs => exact tail_lower D c cs hc hL hx ht

theorem quarter_mem {u : Plane} (q : Fin 4)
    (h0 : (-1:ℝ) ≤ u 0 ∧ u 0 ≤ 1)
    (h1 : (-1:ℝ)+(q:ℝ)/2 ≤ u 1 ∧ u 1 ≤ -1+((q:ℝ)+1)/2) :
    u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q) := by
  intro j
  fin_cases j
  · change u 0 ∈ SourceGrid.interval 1 0
    change (((SourceGrid.interval 1 0).lo):ℝ) ≤ u 0 ∧ u 0 ≤ (((SourceGrid.interval 1 0).hi):ℝ)
    simpa [SourceGrid.interval,SourceGrid.center,SourceGrid.radius] using h0
  · change u 1 ∈ SourceGrid.interval 4 q
    change (((SourceGrid.interval 4 q).lo):ℝ) ≤ u 1 ∧ u 1 ≤ (((SourceGrid.interval 4 q).hi):ℝ)
    simp only [SourceGrid.interval,SourceGrid.center,SourceGrid.radius]
    push_cast
    constructor <;> linarith [h1.1,h1.2]

theorem half_covered (b : Fin 2) {u : Plane} (hu : u ∈ HistoricalCrossingDomains.sourceBox b) :
    ∃ q : Fin 4, (if b=0 then q.val < 2 else 2 ≤ q.val) ∧
      u ∈ SourceGrid.cell ![1,4] (SourceGrid.quarterIndex 4 q) := by
  have h0 : (-1:ℝ) ≤ u 0 ∧ u 0 ≤ 1 := ⟨hu.1.1 0,hu.1.2 0⟩
  have h1 : (-1:ℝ) ≤ u 1 ∧ u 1 ≤ 1 := ⟨hu.1.1 1,hu.1.2 1⟩
  by_cases hb : b=0
  · have hh : u 1 ≤ 0 := by simpa only [hb,if_true] using hu.2
    by_cases hs : u 1 ≤ -(1:ℝ)/2
    · refine ⟨0,by simp [hb],quarter_mem 0 h0 ?_⟩
      norm_num
      exact ⟨h1.1,by linarith⟩
    · refine ⟨1,by simp [hb],quarter_mem 1 h0 ?_⟩
      norm_num
      exact ⟨by linarith [not_le.mp hs],hh⟩
  · have hh : 0 ≤ u 1 := by simpa only [hb,if_false] using hu.2
    by_cases hs : u 1 ≤ (1:ℝ)/2
    · refine ⟨2,by simp [hb],quarter_mem 2 h0 ?_⟩
      norm_num
      exact ⟨hh,hs⟩
    · refine ⟨3,by simp [hb],quarter_mem 3 h0 ?_⟩
      norm_num
      exact ⟨(not_le.mp hs).le,h1.2⟩

end ABCFlow.HistoricalTraceHeight

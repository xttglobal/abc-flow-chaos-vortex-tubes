/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalHeightTools
import ABCFlow.HistoricalCrossingDomains

/-! Finite departure-height certificate, keeping the two source parameters
correlated in the initial field and using a one-sided physical-time enclosure. -/
set_option autoImplicit false
namespace ABCFlow.HistoricalDepartureCertificate
open Set HistoricalHeightTools

structure Rectangle where
  center : Fin 2 → ℚ
  frame : Fin 2 → Fin 2 → ℚ

def Rectangle.hset (D : Rectangle) : HSet where
  center i := D.center i
  exit i := D.frame 0 i
  entry i := D.frame 1 i

def parameters (b : Fin 2) : Fin 2 → RationalInterval :=
  ![⟨-1,1⟩,if b=0 then ⟨-1,0⟩ else ⟨0,1⟩]

def fullBox (D : Rectangle) : JetChecker.Box :=
  ![((RationalInterval.point (D.center 0)).add
      ((RationalInterval.point (D.frame 0 0)).mul ⟨-1,1⟩)).add
      ((RationalInterval.point (D.frame 1 0)).mul ⟨-1,1⟩),
    ((RationalInterval.point (D.center 1)).add
      ((RationalInterval.point (D.frame 0 1)).mul ⟨-1,1⟩)).add
      ((RationalInterval.point (D.frame 1 1)).mul ⟨-1,1⟩),TrigInterval.piBounds]

def centerBox (D : Rectangle) : JetChecker.Box :=
  ![RationalInterval.point (D.center 0),RationalInterval.point (D.center 1),TrigInterval.piBounds]

structure TrigBoxes where
  sin : JetChecker.Box
  cos : JetChecker.Box
  winding : Fin 3 → ℤ
  reflect : Fin 3 → Bool

def TrigBoxes.Valid (T : TrigBoxes) (P : JetChecker.Box) : Prop :=
  (∀ i, (TrigInterval.reducedSin 24 (P i) (T.winding i) (T.reflect i)).Included (T.sin i)) ∧
  (∀ i, (TrigInterval.reducedCos 24 (P i) (T.winding i) (T.reflect i)).Included (T.cos i))

instance (T : TrigBoxes) (P : JetChecker.Box) : Decidable (T.Valid P) := by
  unfold TrigBoxes.Valid; infer_instance

theorem TrigBoxes.sound {T : TrigBoxes} {P : JetChecker.Box} (hT : T.Valid P)
    {x : Space} (hx : ∀ i, x i ∈ P i) :
    (∀ i, Real.sin (x i) ∈ T.sin i) ∧ (∀ i, Real.cos (x i) ∈ T.cos i) :=
  ⟨fun i => RationalInterval.mem_of_included (hT.1 i)
      (TrigInterval.reducedSin_mem 24 (hx i) (T.winding i) (T.reflect i)),
   fun i => RationalInterval.mem_of_included (hT.2 i)
      (TrigInterval.reducedCos_mem 24 (hx i) (T.winding i) (T.reflect i))⟩

structure Certificate where
  time : ℚ
  initial : TrigBoxes
  center : TrigBoxes
  coarse : TrigBoxes
  refined : TrigBoxes

def coarseBox (D : Rectangle) (c : Certificate) : JetChecker.Box :=
  fun i => (fullBox D i).pad (2*c.time)

def refinedBox (D : Rectangle) (c : Certificate) : JetChecker.Box :=
  fun i => (fullBox D i).add ((LocalEventAcceleration.fieldBox c.coarse.sin c.coarse.cos i).mul ⟨0,c.time⟩)

def gradient (D : Rectangle) (c : Certificate) (j : Fin 2) : RationalInterval :=
  ((c.initial.sin 0).neg.mul (RationalInterval.point (D.frame j 0))).add
    ((c.initial.cos 1).mul (RationalInterval.point (D.frame j 1)))

def initialSpeed (D : Rectangle) (c : Certificate) (b : Fin 2) : RationalInterval :=
  ((c.center.sin 1).add (c.center.cos 0)).add
    ((((gradient D c 0).mul (parameters b 0)).add
      ((gradient D c 1).mul (parameters b 1))).mul ⟨0,1⟩)

def Valid (D : Rectangle) (c : Certificate) (b : Fin 2) (margin : ℚ) : Prop :=
  0 ≤ c.time ∧ c.time ≤ 1/8 ∧
  c.initial.Valid (fullBox D) ∧ c.center.Valid (centerBox D) ∧
  c.coarse.Valid (coarseBox D c) ∧ c.refined.Valid (refinedBox D c) ∧
  margin ≤ (initialSpeed D c b).lo*c.time+
    (accelerationZBox c.refined.sin c.refined.cos).lo*c.time^2/2

instance (D : Rectangle) (c : Certificate) (b : Fin 2) (margin : ℚ) :
    Decidable (Valid D c b margin) := by unfold Valid; infer_instance

theorem fullBox_mem (D : Rectangle) {u : Plane} (hu : u ∈ HSet.square) :
    ∀ i, D.hset.chart u i ∈ fullBox D i := by
  have hp (j : Fin 2) : u j ∈ (⟨-1,1⟩:RationalInterval) := by
    change ((-1:ℚ):ℝ) ≤ u j ∧ u j ≤ ((1:ℚ):ℝ)
    simpa only [Rat.cast_neg,Rat.cast_one] using
      (show (-1:ℝ) ≤ u j ∧ u j ≤ 1 from ⟨hu.1 j,hu.2 j⟩)
  have h (i : Fin 2) := RationalInterval.add_mem
    (RationalInterval.add_mem (RationalInterval.mem_point (D.center i))
      (RationalInterval.mul_mem (RationalInterval.mem_point (D.frame 0 i)) (hp 0)))
    (RationalInterval.mul_mem (RationalInterval.mem_point (D.frame 1 i)) (hp 1))
  intro i
  fin_cases i
  · convert! h 0 using 1 <;> (try dsimp [HSet.chart,Rectangle.hset,fullBox]) <;> ring
  · convert! h 1 using 1 <;> (try dsimp [HSet.chart,Rectangle.hset,fullBox]) <;> ring
  · exact TrigInterval.pi_mem

theorem parameters_mem {b : Fin 2} {u : Plane}
    (hu : u ∈ HistoricalCrossingDomains.sourceBox b) : ∀ j, u j ∈ parameters b j := by
  intro j
  fin_cases j
  · change ((-1:ℚ):ℝ) ≤ u 0 ∧ u 0 ≤ ((1:ℚ):ℝ)
    simpa only [Rat.cast_neg,Rat.cast_one] using
      (show (-1:ℝ) ≤ u 0 ∧ u 0 ≤ 1 from ⟨hu.1.1 0,hu.1.2 0⟩)
  · by_cases hb : b=0
    · have hh : u 1 ≤ 0 := by simpa only [hb,if_true] using hu.2
      simp only [parameters,hb,if_true]
      change ((-1:ℚ):ℝ) ≤ u 1 ∧ u 1 ≤ ((0:ℚ):ℝ)
      simpa only [Rat.cast_neg,Rat.cast_one,Rat.cast_zero] using
        (show (-1:ℝ) ≤ u 1 ∧ u 1 ≤ 0 from ⟨hu.1.1 1,hh⟩)
    · have hh : 0 ≤ u 1 := by simpa only [hb,if_false] using hu.2
      simp only [parameters,hb,if_false]
      change ((0:ℚ):ℝ) ≤ u 1 ∧ u 1 ≤ ((1:ℚ):ℝ)
      simpa only [Rat.cast_one,Rat.cast_zero] using
        (show (0:ℝ) ≤ u 1 ∧ u 1 ≤ 1 from ⟨hh,hu.1.2 1⟩)

theorem initial_speed_mem {D : Rectangle} {c : Certificate} {b : Fin 2} {margin : ℚ}
    (hc : Valid D c b margin) {u : Plane} (hu : u ∈ HistoricalCrossingDomains.sourceBox b) :
    field (D.hset.chart u) 2 ∈ initialSpeed D c b := by
  have hcenter : ∀ i, D.hset.chart 0 i ∈ centerBox D i := by
    intro i
    fin_cases i
    · convert! RationalInterval.mem_point (D.center 0) using 1 <;>
        simp [Rectangle.hset,HSet.chart,centerBox]
    · convert! RationalInterval.mem_point (D.center 1) using 1 <;>
        simp [Rectangle.hset,HSet.chart,centerBox]
    · exact TrigInterval.pi_mem
  have hT := TrigBoxes.sound hc.2.2.2.1 hcenter
  apply source_field_mem D.hset (parameters_mem hu) (RationalInterval.add_mem (hT.1 1) (hT.2 0))
  all_goals
    intro r hr
    have hv : (fun j => r*u j) ∈ HSet.square := by
      constructor
      · intro j
        change (-1:ℝ) ≤ r*u j
        have hl : (-1:ℝ) ≤ u j := hu.1.1 j
        nlinarith [hr.1,hr.2]
      · intro j
        change r*u j ≤ (1:ℝ)
        have hh : u j ≤ (1:ℝ) := hu.1.2 j
        nlinarith [hr.1,hr.2]
    have hs := TrigBoxes.sound hc.2.2.1 (fullBox_mem D hv)
    exact RationalInterval.add_mem
      (RationalInterval.mul_mem (RationalInterval.neg_mem (hs.1 0)) (RationalInterval.mem_point _))
      (RationalInterval.mul_mem (hs.2 1) (RationalInterval.mem_point _))

theorem height_at_start {D : Rectangle} {c : Certificate} {b : Fin 2} {margin : ℚ}
    (hc : Valid D c b margin) {u : Plane} (hu : u ∈ HistoricalCrossingDomains.sourceBox b) :
    Real.pi+(margin:ℝ) ≤ coverFlow (c.time:ℝ) (D.hset.chart u) 2 := by
  have hP := fullBox_mem D hu.1
  have hF (r : ℝ) (hr : r ∈ Icc 0 (c.time:ℝ)) :
      ∀ i, field (coverFlow r (D.hset.chart u)) i ∈
        LocalEventAcceleration.fieldBox c.coarse.sin c.coarse.cos i := by
    have hp := LocalEventAcceleration.local_position_mem
      (s := 0) (by simpa only [Flow.map_zero_apply] using hP)
      (show |r-0| ≤ (c.time:ℝ) by simpa only [sub_zero,abs_of_nonneg hr.1] using hr.2)
    have hT := TrigBoxes.sound hc.2.2.2.2.1 hp
    exact LocalEventAcceleration.field_mem hT.1 hT.2
  have hA (r : ℝ) (hr : r ∈ Icc 0 (c.time:ℝ)) :
      ((accelerationZBox c.refined.sin c.refined.cos).lo:ℝ) ≤
        jacobian (coverFlow r (D.hset.chart u)) (field (coverFlow r (D.hset.chart u))) 2 := by
    have hp := position_of_field_box hc.1 hP hF hr
    have hT := TrigBoxes.sound hc.2.2.2.2.2.1 hp
    exact (acceleration_z_mem hT.1 hT.2).1
  have hh := actual_quadratic_lower (D.hset.chart u) (Rat.cast_nonneg.mpr hc.1)
    (initial_speed_mem hc hu).1 hA
  have hgate : (margin:ℝ) ≤ (initialSpeed D c b).lo*(c.time:ℝ)+
      (accelerationZBox c.refined.sin c.refined.cos).lo*(c.time:ℝ)^2/2 := by
    exact_mod_cast hc.2.2.2.2.2.2
  simp only [HSet.chart_z] at hh
  linarith

end ABCFlow.HistoricalDepartureCertificate

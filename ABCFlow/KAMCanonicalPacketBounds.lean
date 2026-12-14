/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCanonicalAreaCubic
import ABCFlow.KAMFluxJetBounds

/-! Rational bounds for the compact raw packet and the algebraically cancelled
linear transforms. Membership binds all eighteen scalars to the same actual
return map and core. No precision or concrete packet is assumed to be certified. -/
set_option autoImplicit false

namespace ABCFlow.KAM.CanonicalPacketBounds
open RationalInterval FluxJetBounds
variable {c : Core} {m : Plane} {T : ℝ}

structure Packet where
  A : Fin 2 → PlaneBox
  H : Fin 3 → PlaneBox
  K : Fin 4 → PlaneBox

def Packet.Mem (P : Packet) (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  (∀ j, FluxJetBounds.Mem (N.rawColumn j) (P.A j)) ∧
  (∀ j, FluxJetBounds.Mem (N.rawHessian j) (P.H j)) ∧
  (∀ j, FluxJetBounds.Mem (N.rawCubic j) (P.K j))

def addBox (U V : PlaneBox) : PlaneBox := fun j => (U j).add (V j)
def subBox (U V : PlaneBox) : PlaneBox := fun j => (U j).add (V j).neg
def scaleBox (a : RationalInterval) (V : PlaneBox) : PlaneBox := fun j => a.mul (V j)

theorem addBox_mem {u v : Plane} {U V : PlaneBox}
    (hu : FluxJetBounds.Mem u U) (hv : FluxJetBounds.Mem v V) :
    FluxJetBounds.Mem (u+v) (addBox U V) := fun j => add_mem (hu j) (hv j)
theorem subBox_mem {u v : Plane} {U V : PlaneBox}
    (hu : FluxJetBounds.Mem u U) (hv : FluxJetBounds.Mem v V) :
    FluxJetBounds.Mem (u-v) (subBox U V) := by
  intro j
  change u j - v j ∈ (U j).add (V j).neg
  simpa only [sub_eq_add_neg] using add_mem (hu j) (neg_mem (hv j))
theorem scaleBox_mem {a : ℝ} {u : Plane} {A : RationalInterval} {U : PlaneBox}
    (ha : a ∈ A) (hu : FluxJetBounds.Mem u U) :
    FluxJetBounds.Mem (a • u) (scaleBox A U) := fun j => mul_mem ha (hu j)

def reciprocalBox (n : ℕ) (c : Core) : RationalInterval := (densityBox n c).positiveReciprocal
def inverseColumns (n : ℕ) (c : Core) (P : Packet) : Fin 2 → PlaneBox :=
  ![scaleBox (reciprocalBox n c) (P.A 0),P.A 1]
def inverseHessians (n : ℕ) (c : Core) (P : Packet) : Fin 3 → PlaneBox :=
  let r := reciprocalBox n c
  ![scaleBox (r.pow 2) (P.H 0),scaleBox r (P.H 1),P.H 2]
def linearColumns (n : ℕ) (c : Core) (P : Packet) : Fin 2 → PlaneBox :=
  ![![(P.A 0) 0,(reciprocalBox n c).mul ((P.A 0) 1)],
    ![(densityBox n c).mul ((P.A 1) 0),(P.A 1) 1]]
def transformedHessians (n : ℕ) (c : Core) (P : Packet) : Fin 3 → PlaneBox :=
  let r := reciprocalBox n c
  ![![r.mul ((P.H 0) 0),(r.pow 2).mul ((P.H 0) 1)],
    ![(P.H 1) 0,r.mul ((P.H 1) 1)],
    ![(densityBox n c).mul ((P.H 2) 0),(P.H 2) 1]]
def transformedCubics (n : ℕ) (c : Core) (P : Packet) : Fin 4 → PlaneBox :=
  let r := reciprocalBox n c
  ![![(r.pow 2).mul ((P.K 0) 0),(r.pow 3).mul ((P.K 0) 1)],
    ![r.mul ((P.K 1) 0),(r.pow 2).mul ((P.K 1) 1)],
    ![(P.K 2) 0,r.mul ((P.K 2) 1)],
    ![(densityBox n c).mul ((P.K 3) 0),(P.K 3) 1]]
def hessianCorrections (n : ℕ) (c : Core) : Fin 2 → RationalInterval :=
  let r := reciprocalBox n c; let G := FluxDensityBounds.boxes n c
  ![(G 1).mul (r.pow 2),(G 2).mul r]
def cubicCorrections (n : ℕ) (c : Core) : Fin 3 → RationalInterval :=
  let r := reciprocalBox n c; let G := FluxDensityBounds.boxes n c
  ![(G 3).mul (r.pow 3),(G 4).mul (r.pow 2),(G 5).mul r]

theorem reciprocalBox_mem (n : ℕ) (c : Core) {m : Plane} (hm : m ∈ recordedFixedBox c) :
    densityReciprocal c m ∈ reciprocalBox n c :=
  positiveReciprocal_mem (densityBox_pos n c) (densityBox_mem n c hm)

theorem inverseColumns_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (j : Fin 2) :
    FluxJetBounds.Mem (N.inverseRawColumn j) (inverseColumns n c P j) := by
  fin_cases j
  · exact scaleBox_mem (reciprocalBox_mem n c hm) (hP.1 0)
  · exact hP.1 1
theorem inverseHessians_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (j : Fin 3) :
    FluxJetBounds.Mem (N.inverseRawHessian j) (inverseHessians n c P j) := by
  fin_cases j
  · exact scaleBox_mem (pow_mem (reciprocalBox_mem n c hm) 2) (hP.2.1 0)
  · exact scaleBox_mem (reciprocalBox_mem n c hm) (hP.2.1 1)
  · exact hP.2.1 2
theorem linearColumns_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (j : Fin 2) :
    FluxJetBounds.Mem (N.canonicalLinear j) (linearColumns n c P j) := by
  intro i
  fin_cases j <;> fin_cases i
  · exact hP.1 0 0
  · exact mul_mem (reciprocalBox_mem n c hm) (hP.1 0 1)
  · exact mul_mem (densityBox_mem n c hm) (hP.1 1 0)
  · exact hP.1 1 1
theorem transformedHessians_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (j : Fin 3) :
    FluxJetBounds.Mem (N.fluxTransformedHessian j) (transformedHessians n c P j) := by
  intro i
  fin_cases j <;> fin_cases i
  · exact mul_mem (reciprocalBox_mem n c hm) (hP.2.1 0 0)
  · exact mul_mem (pow_mem (reciprocalBox_mem n c hm) 2) (hP.2.1 0 1)
  · exact hP.2.1 1 0
  · exact mul_mem (reciprocalBox_mem n c hm) (hP.2.1 1 1)
  · exact mul_mem (densityBox_mem n c hm) (hP.2.1 2 0)
  · exact hP.2.1 2 1
theorem transformedCubics_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) {P : Packet} (hP : P.Mem N) (j : Fin 4) :
    FluxJetBounds.Mem (N.fluxTransformedCubic j) (transformedCubics n c P j) := by
  intro i
  fin_cases j <;> fin_cases i
  · exact mul_mem (pow_mem (reciprocalBox_mem n c hm) 2) (hP.2.2 0 0)
  · exact mul_mem (pow_mem (reciprocalBox_mem n c hm) 3) (hP.2.2 0 1)
  · exact mul_mem (reciprocalBox_mem n c hm) (hP.2.2 1 0)
  · exact mul_mem (pow_mem (reciprocalBox_mem n c hm) 2) (hP.2.2 1 1)
  · exact hP.2.2 2 0
  · exact mul_mem (reciprocalBox_mem n c hm) (hP.2.2 2 1)
  · exact mul_mem (densityBox_mem n c hm) (hP.2.2 3 0)
  · exact hP.2.2 3 1
theorem hessianCorrections_mem (n : ℕ) (c : Core) {m : Plane} (hm : m ∈ recordedFixedBox c) :
    densityA c m*(densityReciprocal c m)^2 ∈ hessianCorrections n c 0 ∧
    densityB c m*densityReciprocal c m ∈ hessianCorrections n c 1 :=
  ⟨mul_mem (FluxDensityBounds.boxes_mem n c hm 1) (pow_mem (reciprocalBox_mem n c hm) 2),
   mul_mem (FluxDensityBounds.boxes_mem n c hm 2) (reciprocalBox_mem n c hm)⟩
theorem cubicCorrections_mem (n : ℕ) (c : Core) {m : Plane} (hm : m ∈ recordedFixedBox c) :
    densityAA c m*(densityReciprocal c m)^3 ∈ cubicCorrections n c 0 ∧
    densityAB c m*(densityReciprocal c m)^2 ∈ cubicCorrections n c 1 ∧
    densityBB c m*densityReciprocal c m ∈ cubicCorrections n c 2 :=
  ⟨mul_mem (FluxDensityBounds.boxes_mem n c hm 3) (pow_mem (reciprocalBox_mem n c hm) 3),
   mul_mem (FluxDensityBounds.boxes_mem n c hm 4) (pow_mem (reciprocalBox_mem n c hm) 2),
   mul_mem (FluxDensityBounds.boxes_mem n c hm 5) (reciprocalBox_mem n c hm)⟩

end ABCFlow.KAM.CanonicalPacketBounds


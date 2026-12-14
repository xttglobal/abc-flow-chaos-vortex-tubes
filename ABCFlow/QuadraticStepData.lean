/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTransport
import ABCFlow.HessianStepChecker
import ABCFlow.AffineFrameBounds

/-! # Rational data and acceptance conditions for quadratic transport

The affine base certifies the centre and eight first-variation columns.
Its affine parameter box is not used for quadratic transport. The input
source parameters and their exact monomials come from `input`.
-/

set_option autoImplicit false

namespace ABCFlow

structure QuadraticStepCertificate where
  input : QuadraticDoubleton
  output : QuadraticDoubleton
  base : AffineStepCertificate 8
  hessianSin : Fin 3 → JetChecker.Table
  hessianCos : Fin 3 → JetChecker.Table
  hessianBox : Fin 3 → JetChecker.Box
  hessianTube : Fin 3 → JetChecker.Box
  inverse : Fin 3 → RationalVector
  tubeBox : JetChecker.Box

namespace QuadraticStepCertificate

def linearIndex (j : Fin 2) : Fin 8 := (j.castAdd 3).castAdd 3
def quadraticIndex (j : Fin 3) : Fin 8 := (j.natAdd 2).castAdd 3
def remainderIndex (j : Fin 3) : Fin 8 := j.natAdd 5

def leftIndex : Fin 3 → Fin 2 := ![0, 0, 1]
def rightIndex : Fin 3 → Fin 2 := ![0, 1, 1]
def hessianDivisor (j : Fin 3) : ℕ := if j = 1 then 1 else 2

def inputFrame (c : QuadraticStepCertificate) : Fin 8 → RationalVector :=
  fun j => Fin.addCases (m := 5) (n := 3) c.input.affineHull.frame c.input.remainderFrame j

def hessian (c : QuadraticStepCertificate) (j : Fin 3) : HessianStepCertificate c.base where
  left := linearIndex (leftIndex j)
  right := linearIndex (rightIndex j)
  sinTable := c.hessianSin j
  cosTable := c.hessianCos j
  outputBox := c.hessianBox j
  tubeBox := c.hessianTube j

def rowBox (a : RationalVector) (B : JetChecker.Box) : RationalInterval :=
  RationalInterval.sum Finset.univ fun i => (RationalInterval.point (a i)).mul (B i)

def differenceBox (B : JetChecker.Box) (v : RationalVector) : JetChecker.Box :=
  fun i => (B i).add (RationalInterval.point (-v i))

def linearBox (c : QuadraticStepCertificate) (j : Fin 2) : JetChecker.Box :=
  c.base.derivativeBox (linearIndex j)

def quadraticBox (c : QuadraticStepCertificate) (j : Fin 3) : JetChecker.Box := fun i =>
  (c.base.derivativeBox (quadraticIndex j) i).add ((c.hessianBox j i).divNat (hessianDivisor j))

def quadraticTube (c : QuadraticStepCertificate) (j : Fin 3) : JetChecker.Box := fun i =>
  (c.base.derivativeTube (quadraticIndex j) i).add ((c.hessianTube j i).divNat (hessianDivisor j))

def transformedPredictorError (c : QuadraticStepCertificate) (a : RationalVector) : RationalInterval :=
  (((rowBox a (differenceBox c.base.position.outputBox c.output.center)).add
    (RationalInterval.sum Finset.univ fun j => (c.input.parameters j).mul
      (rowBox a (differenceBox (c.linearBox j) (c.output.linearFrame j))))).add
    (RationalInterval.sum Finset.univ fun j => (QuadraticDoubleton.monomialBox c.input.parameters j).mul
      (rowBox a (differenceBox (c.quadraticBox j) (c.output.quadraticFrame j))))).add
    (RationalInterval.sum Finset.univ fun j => (c.input.remainderBox j).mul
      (rowBox a (c.base.derivativeBox (remainderIndex j))))

def transformedRemainder (c : QuadraticStepCertificate) (a : RationalVector) : RationalInterval :=
  (c.transformedPredictorError a).pad (rowMagnitude a *
    RationalQuadraticBounds.quadraticLinearPad (RationalInterval.point c.base.position.time)
      c.input.linearOffsetBox c.input.nonlinearOffsetBox)

def predictorTube (c : QuadraticStepCertificate) (i : Fin 3) : RationalInterval :=
  (((c.base.position.tubeBox i).add (RationalInterval.sum Finset.univ fun j =>
    (c.input.parameters j).mul (c.base.derivativeTube (linearIndex j) i))).add
    (RationalInterval.sum Finset.univ fun j =>
      (QuadraticDoubleton.monomialBox c.input.parameters j).mul (c.quadraticTube j i))).add
    (RationalInterval.sum Finset.univ fun j =>
      (c.input.remainderBox j).mul (c.base.derivativeTube (remainderIndex j) i))

def tubeCandidate (c : QuadraticStepCertificate) (i : Fin 3) : RationalInterval :=
  (c.predictorTube i).pad (RationalQuadraticBounds.quadraticLinearPad ⟨0, c.base.position.time⟩
    c.input.linearOffsetBox c.input.nonlinearOffsetBox)

def recenter (c : QuadraticStepCertificate) : FrameRecenterCertificate where
  frame := c.output.remainderFrame
  inverse := c.inverse
  inputBox := fun _ => RationalInterval.point 0
  coordinateBox := c.output.remainderBox

def Valid (c : QuadraticStepCertificate) : Prop :=
  c.base.inputFrame = c.inputFrame ∧
    (∀ i : Fin 3, (RationalInterval.point (c.input.center i)).Included (c.base.position.initialBox i)) ∧
    (∀ j : Fin 2, (c.input.parameters j).Included (c.output.parameters j)) ∧
    (∀ j : Fin 3, (c.hessian j).Valid) ∧ c.recenter.InverseValid ∧
    (∀ j : Fin 3, (c.transformedRemainder (c.inverse j)).Included (c.output.remainderBox j)) ∧
    ∀ i : Fin 3, (c.tubeCandidate i).Included (c.tubeBox i)

instance (c : QuadraticStepCertificate) : Decidable c.Valid := by
  unfold Valid FrameRecenterCertificate.InverseValid
  infer_instance

def check (c : QuadraticStepCertificate) : Bool := c.base.check && decide c.Valid

theorem check_of_parts (c : QuadraticStepCertificate) (hb : c.base.check = true) (hv : c.Valid) :
    c.check = true := by
  rw [check, Bool.and_eq_true]
  exact ⟨hb, decide_eq_true hv⟩

theorem base_checked {c : QuadraticStepCertificate} (h : c.check = true) : c.base.check = true := by
  simp only [check, Bool.and_eq_true] at h
  exact h.1

theorem valid_of_check {c : QuadraticStepCertificate} (h : c.check = true) : c.Valid := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem hessian_checked {c : QuadraticStepCertificate} (h : c.check = true) (j : Fin 3) :
    (c.hessian j).check = true :=
  (c.hessian j).check_of_parts (base_checked h) ((valid_of_check h).2.2.2.1 j)

theorem center_mem {c : QuadraticStepCertificate} (h : c.check = true) (i : Fin 3) :
    rationalVector c.input.center i ∈ c.base.position.initialBox i :=
  RationalInterval.mem_of_included ((valid_of_check h).2.1 i) (RationalInterval.mem_point _)

theorem time_nonneg {c : QuadraticStepCertificate} (h : c.check = true) : 0 ≤ c.base.position.time :=
  c.base.position.time_nonneg (AffineStepCertificate.position_checked (base_checked h))

end QuadraticStepCertificate
end ABCFlow

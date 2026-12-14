/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SecondVariationalChecker
import ABCFlow.AffineStepTube

/-!
# Checked local Hessian entries for affine frame directions

The base position and first-variation tables are reused. Acceptance checks
the second-variation recurrences, initial values and Hessian-series tail,
for both the endpoint and the complete physical-time window.
-/

set_option autoImplicit false

namespace ABCFlow

structure HessianStepCertificate {m : ℕ} (base : AffineStepCertificate m) where
  left : Fin m
  right : Fin m
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table
  outputBox : JetChecker.Box
  tubeBox : JetChecker.Box

namespace HessianStepCertificate

def InputValid {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base) : Prop :=
  ∀ i : Fin 3,
    ((((base.position.sinTable 0 i).neg).mul (RationalInterval.point (base.inputFrame c.left i))).mul
      (RationalInterval.point (base.inputFrame c.right i))).Included (c.sinTable 0 i) ∧
    ((((base.position.cosTable 0 i).neg).mul (RationalInterval.point (base.inputFrame c.left i))).mul
      (RationalInterval.point (base.inputFrame c.right i))).Included (c.cosTable 0 i)

def OutputValid {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base) : Prop :=
  ∀ i : Fin 3, (SecondVariationalChecker.step (base.position.order + 1)
    (base.variation c.left).directionBox (base.variation c.right).directionBox c.sinTable c.cosTable
    (RationalInterval.point base.position.time) i).Included (c.outputBox i)

def TubeValid {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base) : Prop :=
  ∀ i : Fin 3, (SecondVariationalChecker.step (base.position.order + 1)
    (base.variation c.left).directionBox (base.variation c.right).directionBox c.sinTable c.cosTable
    ⟨0, base.position.time⟩ i).Included (c.tubeBox i)

def Valid {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base) : Prop :=
  SecondVariationalChecker.Valid base.position.order base.position.sinTable base.position.cosTable
    (base.sinTable c.left) (base.cosTable c.left) (base.sinTable c.right) (base.cosTable c.right)
    c.sinTable c.cosTable ∧ c.InputValid ∧ c.OutputValid ∧ c.TubeValid

instance {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base) : Decidable c.Valid := by
  unfold Valid InputValid OutputValid TubeValid
  infer_instance

def check {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base) : Bool :=
  base.check && decide c.Valid

theorem check_of_parts {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base)
    (hb : base.check = true) (hv : c.Valid) : c.check = true := by
  rw [check, Bool.and_eq_true]
  exact ⟨hb, decide_eq_true hv⟩

theorem base_checked {m : ℕ} {base : AffineStepCertificate m} {c : HessianStepCertificate base}
    (h : c.check = true) : base.check = true := by
  simp only [check, Bool.and_eq_true] at h
  exact h.1

theorem valid_of_check {m : ℕ} {base : AffineStepCertificate m} {c : HessianStepCertificate base}
    (h : c.check = true) : c.Valid := by
  simp only [check, Bool.and_eq_true] at h
  exact of_decide_eq_true h.2

theorem jets_mem {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base)
    (h : c.check = true) (x : Space) (hx : ∀ i, x i ∈ base.position.initialBox i) :
    ∀ n ≤ base.position.order, ∀ i,
      TimeJets.sinSecondVariation n x (rationalVector (base.inputFrame c.left))
        (rationalVector (base.inputFrame c.right)) i ∈ c.sinTable n i ∧
      TimeJets.cosSecondVariation n x (rationalVector (base.inputFrame c.left))
        (rationalVector (base.inputFrame c.right)) i ∈ c.cosTable n i := by
  have hb := base_checked h
  have hp := AffineStepCertificate.position_checked hb
  obtain ⟨hs, hc⟩ := base.position.input_enclosures hp x hx
  have hj : JetChecker.check base.position.order base.position.sinTable base.position.cosTable = true := by
    simp only [FlowStepCertificate.check, Bool.and_eq_true] at hp
    exact hp.2.1
  have hfirst (j : Fin m) : ∀ n ≤ base.position.order, ∀ i,
      TimeJets.sinVariation n x (rationalVector (base.inputFrame j)) i ∈ base.sinTable j n i ∧
      TimeJets.cosVariation n x (rationalVector (base.inputFrame j)) i ∈ base.cosTable j n i := by
    have hv := base.variation_checked hb j
    obtain ⟨hds, hdc⟩ := (base.variation j).input_enclosures hv x _ hx
      (fun _ => RationalInterval.mem_point _)
    exact VariationalChecker.variations_mem (JetChecker.valid_of_check hj)
      (VariationalStepCertificate.valid_of_check hv).2.2.1 x _ hs hc hds hdc
  apply SecondVariationalChecker.variations_mem (valid_of_check h).1 x _ _
    (JetChecker.jets_mem (JetChecker.valid_of_check hj) x hs hc) (hfirst c.left) (hfirst c.right)
  · intro i
    exact RationalInterval.mem_of_included ((valid_of_check h).2.1 i).1
      (RationalInterval.mul_mem (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i))
        (RationalInterval.mem_point _)) (RationalInterval.mem_point _))
  · intro i
    exact RationalInterval.mem_of_included ((valid_of_check h).2.1 i).2
      (RationalInterval.mul_mem (RationalInterval.mul_mem (RationalInterval.neg_mem (hc i))
        (RationalInterval.mem_point _)) (RationalInterval.mem_point _))

/-- The checked endpoint contains the actual Hessian applied to the two
specified rational frame directions, at every point of the centre box. -/
theorem sound {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base)
    (h : c.check = true) (x : Space) (hx : ∀ i, x i ∈ base.position.initialBox i) :
    ∀ i, flowHessian (base.position.time : ℝ) x (rationalVector (base.inputFrame c.left))
      (rationalVector (base.inputFrame c.right)) i ∈ c.outputBox i := by
  have ht := (AffineStepCertificate.valid_of_check (base_checked h)).1
  intro i
  exact RationalInterval.mem_of_included ((valid_of_check h).2.2.1 i)
    (SecondVariationalChecker.step_mem x _ _ (c.jets_mem h x hx)
      (fun _ => RationalInterval.mem_point _) (fun _ => RationalInterval.mem_point _)
      (n := base.position.order + 1) le_rfl (by linarith) (RationalInterval.mem_point base.position.time) i)

/-- The same Hessian entry is enclosed at every time in the step. -/
theorem tube_sound {m : ℕ} {base : AffineStepCertificate m} (c : HessianStepCertificate base)
    (h : c.check = true) (x : Space) (hx : ∀ i, x i ∈ base.position.initialBox i)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (base.position.time : ℝ)) :
    ∀ i, flowHessian t x (rationalVector (base.inputFrame c.left))
      (rationalVector (base.inputFrame c.right)) i ∈ c.tubeBox i := by
  have hsmall := AffineStepCertificate.tube_time_small (base_checked h)
  intro i
  exact RationalInterval.mem_of_included ((valid_of_check h).2.2.2 i)
    (SecondVariationalChecker.step_mem x _ _ (c.jets_mem h x hx)
      (fun _ => RationalInterval.mem_point _) (fun _ => RationalInterval.mem_point _)
      (n := base.position.order + 1) le_rfl (by linarith)
      (show t ∈ (⟨0, base.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩) i)

end HessianStepCertificate
end ABCFlow

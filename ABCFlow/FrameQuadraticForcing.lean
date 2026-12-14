/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FrameJetLinearCarry
import ABCFlow.TransportedProjectedChecker
import ABCFlow.DoubletonTangent

/-! A finite quadratic forcing producer uniform in two framed directions.
One shared position certificate and three accepted frame-column prefixes supply
the lower coefficients. Only the pair recurrence and initial gates are
checked here. This is not an off-center framed source-jet step. -/

set_option autoImplicit false
noncomputable section
namespace ABCFlow

structure FrameJetBasis where
  position : FlowStepCertificate
  frame : Fin 3 → RationalVector
  columns : Fin 3 → EndpointVariation
  column_position : ∀ j, (columns j).position = position

namespace FrameJetBasis

def Valid (b : FrameJetBasis) : Prop :=
  (∀ j : Fin 3, (b.columns j).Valid) ∧
    ∀ j i : Fin 3, (RationalInterval.point (b.frame j i)).Included ((b.columns j).directionBox i)

instance (b : FrameJetBasis) : Decidable b.Valid := by unfold Valid; infer_instance

def sinTable (b : FrameJetBasis) (Z : JetChecker.Box) : JetChecker.Table :=
  FrameJetLinearCarry.frameTable Z (fun j => (b.columns j).sinTable)

def cosTable (b : FrameJetBasis) (Z : JetChecker.Box) : JetChecker.Table :=
  FrameJetLinearCarry.frameTable Z (fun j => (b.columns j).cosTable)

theorem coefficients_mem (b : FrameJetBasis) (hp : b.position.check = true) (hb : b.Valid)
    (x : Space) (hx : ∀ i, x i ∈ b.position.initialBox i)
    {Z : JetChecker.Box} {ζ : Fin 3 → ℝ} (hζ : ∀ j, ζ j ∈ Z j)
    (n : ℕ) (hn : ∀ j, n ≤ (b.columns j).order) (i : Fin 3) :
    TimeJets.sinVariation n x (affineCombination b.frame ζ) i ∈ b.sinTable Z n i ∧
      TimeJets.cosVariation n x (affineCombination b.frame ζ) i ∈ b.cosTable Z n i :=
  FrameJetLinearCarry.first_coefficients_of_endpoints b.frame b.position b.columns
    hp b.column_position hb.1 hb.2 x hx hζ n hn i

theorem position_coefficients_mem (b : FrameJetBasis) (hp : b.position.check = true)
    (x : Space) (hx : ∀ i, x i ∈ b.position.initialBox i) :
    ∀ n ≤ b.position.order, ∀ i,
      TimeJets.sinJet n x i ∈ b.position.sinTable n i ∧
        TimeJets.cosJet n x i ∈ b.position.cosTable n i := by
  obtain ⟨hs, hc⟩ := b.position.input_enclosures hp x hx
  simp only [FlowStepCertificate.check, Bool.and_eq_true] at hp
  exact JetChecker.jets_mem (JetChecker.valid_of_check hp.2.1) x hs hc

theorem time_lt (b : FrameJetBasis) (hb : b.Valid) :
    TrigInterval.magnitude (RationalInterval.point b.position.time) < 1/2 := by
  simpa only [b.column_position 0] using (hb.1 0).2.1

end FrameJetBasis

structure FrameQuadraticForcing where
  basis : FrameJetBasis
  leftBox : JetChecker.Box
  rightBox : JetChecker.Box
  order : ℕ
  sinTable : JetChecker.Table
  cosTable : JetChecker.Table

namespace FrameQuadraticForcing
open TimeJets TimeTaylor

def leftWorld (c : FrameQuadraticForcing) : JetChecker.Box := frameBox c.basis.frame c.leftBox
def rightWorld (c : FrameQuadraticForcing) : JetChecker.Box := frameBox c.basis.frame c.rightBox

def Valid (c : FrameQuadraticForcing) : Prop :=
  c.order ≤ c.basis.position.order ∧
    (∀ j : Fin 3, c.order ≤ (c.basis.columns j).order) ∧
    SecondVariationalChecker.Valid c.order c.basis.position.sinTable c.basis.position.cosTable
      (c.basis.sinTable c.leftBox) (c.basis.cosTable c.leftBox)
      (c.basis.sinTable c.rightBox) (c.basis.cosTable c.rightBox) c.sinTable c.cosTable ∧
    ∀ i : Fin 3,
      ((((c.basis.position.sinTable 0 i).neg).mul (c.leftWorld i)).mul (c.rightWorld i)).Included
        (c.sinTable 0 i) ∧
      ((((c.basis.position.cosTable 0 i).neg).mul (c.leftWorld i)).mul (c.rightWorld i)).Included
        (c.cosTable 0 i)

instance (c : FrameQuadraticForcing) : Decidable c.Valid := by unfold Valid; infer_instance

theorem jets_mem (c : FrameQuadraticForcing) (hp : c.basis.position.check = true)
    (hb : c.basis.Valid) (hc : c.Valid) (x : Space)
    (hx : ∀ i, x i ∈ c.basis.position.initialBox i)
    {ζ η : Fin 3 → ℝ} (hζ : ∀ j, ζ j ∈ c.leftBox j) (hη : ∀ j, η j ∈ c.rightBox j) :
    ∀ n ≤ c.order, ∀ i,
      sinSecondVariation n x (affineCombination c.basis.frame ζ)
        (affineCombination c.basis.frame η) i ∈ c.sinTable n i ∧
      cosSecondVariation n x (affineCombination c.basis.frame ζ)
        (affineCombination c.basis.frame η) i ∈ c.cosTable n i := by
  obtain ⟨hs, hcos⟩ := c.basis.position.input_enclosures hp x hx
  refine SecondVariationalChecker.variations_mem hc.2.2.1 x _ _ ?_ ?_ ?_ ?_ ?_
  · intro n hn i
    exact c.basis.position_coefficients_mem hp x hx n (hn.trans hc.1) i
  · intro n hn i
    exact c.basis.coefficients_mem hp hb x hx hζ n (fun j => hn.trans (hc.2.1 j)) i
  · intro n hn i
    exact c.basis.coefficients_mem hp hb x hx hη n (fun j => hn.trans (hc.2.1 j)) i
  · intro i
    exact RationalInterval.mem_of_included (hc.2.2.2 i).1
      (RationalInterval.mul_mem (RationalInterval.mul_mem (RationalInterval.neg_mem (hs i))
        (frameBox_mem c.basis.frame c.leftBox hζ i)) (frameBox_mem c.basis.frame c.rightBox hη i))
  · intro i
    exact RationalInterval.mem_of_included (hc.2.2.2 i).2
      (RationalInterval.mul_mem (RationalInterval.mul_mem (RationalInterval.neg_mem (hcos i))
        (frameBox_mem c.basis.frame c.leftBox hζ i)) (frameBox_mem c.basis.frame c.rightBox hη i))

def projected (c : FrameQuadraticForcing) (a : RationalVector) : RationalInterval :=
  TransportedProjectedChecker.secondStep (c.order+1) a c.leftWorld c.rightWorld
    (fun _ => RationalInterval.point 0) c.sinTable c.cosTable
    (RationalInterval.point c.basis.position.time)

/-- Uniform actual pure Hessian forcing from finite gates. Source displacement
and the incoming-H linear carry are separate from this center producer. -/
theorem projected_mem (c : FrameQuadraticForcing) (hp : c.basis.position.check = true)
    (hb : c.basis.Valid) (hc : c.Valid) (x : Space)
    (hx : ∀ i, x i ∈ c.basis.position.initialBox i)
    {ζ η : Fin 3 → ℝ} (hζ : ∀ j, ζ j ∈ c.leftBox j) (hη : ∀ j, η j ∈ c.rightBox j)
    (a : RationalVector) :
    rationalRow a (flowHessian (c.basis.position.time : ℝ) x
      (affineCombination c.basis.frame ζ) (affineCombination c.basis.frame η)) ∈ c.projected a := by
  have hQ : ∀ n ≤ c.order, ∀ i,
      sinTransportedSecond n x (affineCombination c.basis.frame ζ)
        (affineCombination c.basis.frame η) 0 i ∈ c.sinTable n i ∧
      cosTransportedSecond n x (affineCombination c.basis.frame ζ)
        (affineCombination c.basis.frame η) 0 i ∈ c.cosTable n i := by
    simpa only [sinTransportedSecond, cosTransportedSecond, sinVariation, cosVariation,
      map_zero, add_zero] using c.jets_mem hp hb hc x hx hζ hη
  have h := TransportedProjectedChecker.second_step_mem x
    (affineCombination c.basis.frame ζ) (affineCombination c.basis.frame η) 0 a hQ
    (frameBox_mem c.basis.frame c.leftBox hζ) (frameBox_mem c.basis.frame c.rightBox hη)
    (fun _ => by simpa only [Rat.cast_zero, Pi.zero_apply] using (RationalInterval.mem_point (0 : ℚ)))
    (n := c.order+1) le_rfl (c.basis.time_lt hb) (RationalInterval.mem_point c.basis.position.time)
  simpa only [projected, leftWorld, rightWorld, transportedSecondImage, map_zero, add_zero] using h

end FrameQuadraticForcing
end ABCFlow


/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedSecondVariationalJets
import ABCFlow.EndpointHessian
import ABCFlow.AffineFrameBounds

/-! Finite interval rules for reusing frame columns in higher source jets.
All frame coordinates are arbitrary real values in the supplied boxes. The
linear incoming H/K carries are combined in the output frame, not first boxed
as world-coordinate endpoints. No numerical frame certificate is asserted. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.FrameJetLinearCarry
open TimeJets TimeTaylor

def linearBox {m : ℕ} (Z C : Fin m → RationalInterval) : RationalInterval :=
  RationalInterval.sum Finset.univ (fun j => (Z j).mul (C j))

def frameTable {m : ℕ} (Z : Fin m → RationalInterval)
    (F : Fin m → JetChecker.Table) : JetChecker.Table :=
  fun n i => linearBox Z (fun j => F j n i)

theorem linear_mem {m : ℕ} (L : Space →L[ℝ] ℝ)
    (B : Fin m → RationalVector) {Z C : Fin m → RationalInterval}
    {ζ : Fin m → ℝ} (hζ : ∀ j, ζ j ∈ Z j)
    (hC : ∀ j, L (rationalVector (B j)) ∈ C j) :
    L (affineCombination B ζ) ∈ linearBox Z C := by
  simp only [affineCombination, map_sum, map_smul, smul_eq_mul]
  exact RationalInterval.sum_mem Finset.univ _ _
    (fun j _ => RationalInterval.mul_mem (hζ j) (hC j))

/-- One set of accepted frame-column coefficients serves every incoming
direction whose frame coordinates belong to Z. -/
theorem first_coefficients_mem {m : ℕ} (B : Fin m → RationalVector)
    (x : Space) {Z : Fin m → RationalInterval} {ζ : Fin m → ℝ}
    (hζ : ∀ j, ζ j ∈ Z j) {S C : Fin m → JetChecker.Table}
    (n : ℕ) (i : Fin 3)
    (hF : ∀ j, sinVariation n x (rationalVector (B j)) i ∈ S j n i ∧
      cosVariation n x (rationalVector (B j)) i ∈ C j n i) :
    sinVariation n x (affineCombination B ζ) i ∈ frameTable Z S n i ∧
      cosVariation n x (affineCombination B ζ) i ∈ frameTable Z C n i := by
  exact ⟨linear_mem (fderiv ℝ (fun y => sinJet n y i) x) B hζ (fun j => (hF j).1),
    linear_mem (fderiv ℝ (fun y => cosJet n y i) x) B hζ (fun j => (hF j).2)⟩

/-- This producer uses checked prefix semantics, not just endpoint transfer
membership. The common source point and each direction are explicitly bound. -/
theorem first_coefficients_of_endpoints {m : ℕ} (B : Fin m → RationalVector)
    (p : FlowStepCertificate) (c : Fin m → EndpointVariation)
    (hp : p.check = true) (hpos : ∀ j, (c j).position = p)
    (hc : ∀ j, (c j).Valid)
    (hB : ∀ j i, (RationalInterval.point (B j i)).Included ((c j).directionBox i))
    (x : Space) (hx : ∀ i, x i ∈ p.initialBox i)
    {Z : Fin m → RationalInterval} {ζ : Fin m → ℝ} (hζ : ∀ j, ζ j ∈ Z j)
    (n : ℕ) (hn : ∀ j, n ≤ (c j).order) (i : Fin 3) :
    sinVariation n x (affineCombination B ζ) i ∈ frameTable Z (fun j => (c j).sinTable) n i ∧
      cosVariation n x (affineCombination B ζ) i ∈ frameTable Z (fun j => (c j).cosTable) n i := by
  apply first_coefficients_mem B x hζ n i
  intro j
  have hpj : (c j).position.check = true := by rw [hpos j]; exact hp
  have hxj : ∀ k, x k ∈ (c j).position.initialBox k := by rw [hpos j]; exact hx
  exact (c j).jets_mem hpj (hc j) x (rationalVector (B j)) hxj
    (fun k => RationalInterval.mem_of_included (hB j k) (RationalInterval.mem_point _)) n (hn j) i

/-- Add the incoming-H first variation to the pure pair coefficients before
using the pair as a lower table in a transported cubic recurrence. -/
theorem pair_coefficients_mem {m : ℕ} (B : Fin m → RationalVector)
    (x u v : Space) {Z : Fin m → RationalInterval} {ζ : Fin m → ℝ}
    (hζ : ∀ j, ζ j ∈ Z j) {S C : Fin m → JetChecker.Table}
    {QS QC : JetChecker.Table} (n : ℕ) (i : Fin 3)
    (hF : ∀ j, sinVariation n x (rationalVector (B j)) i ∈ S j n i ∧
      cosVariation n x (rationalVector (B j)) i ∈ C j n i)
    (hQ : sinSecondVariation n x u v i ∈ QS n i ∧ cosSecondVariation n x u v i ∈ QC n i) :
    sinTransportedSecond n x u v (affineCombination B ζ) i ∈
        (QS n i).add (frameTable Z S n i) ∧
      cosTransportedSecond n x u v (affineCombination B ζ) i ∈
        (QC n i).add (frameTable Z C n i) := by
  have h1 := first_coefficients_mem B x hζ n i hF
  exact ⟨RationalInterval.add_mem hQ.1 h1.1, RationalInterval.add_mem hQ.2 h1.2⟩

theorem second_image_split (t : ℝ) (x u v h : Space) :
    transportedSecondImage t x u v h =
      transportedSecondImage t x u v 0 + flowDerivative t x h := by
  simp only [transportedSecondImage, map_zero, add_zero]

theorem third_image_split (t : ℝ) (x u v w huv huw hvw q : Space) :
    transportedThirdImage t x u v w huv huw hvw q =
      transportedThirdImage t x u v w huv huw hvw 0 + flowDerivative t x q := by
  simp only [transportedThirdImage, map_zero, add_zero]

theorem projected_linear_mem {m : ℕ} (t : ℝ) (x : Space)
    (a : RationalVector) (B : Fin m → RationalVector)
    {Z A : Fin m → RationalInterval} {ζ : Fin m → ℝ} (hζ : ∀ j, ζ j ∈ Z j)
    (hA : ∀ j, rationalRow a (flowDerivative t x (rationalVector (B j))) ∈ A j) :
    rationalRow a (flowDerivative t x (affineCombination B ζ)) ∈ linearBox Z A :=
  linear_mem ((rationalRow a).comp (flowDerivative t x)) B hζ hA

theorem projected_second_mem {m : ℕ} (t : ℝ) (x u v : Space)
    (a : RationalVector) (B : Fin m → RationalVector)
    {Z A : Fin m → RationalInterval} {ζ : Fin m → ℝ} (hζ : ∀ j, ζ j ∈ Z j)
    (hA : ∀ j, rationalRow a (flowDerivative t x (rationalVector (B j))) ∈ A j)
    {N : RationalInterval} (hN : rationalRow a (transportedSecondImage t x u v 0) ∈ N) :
    rationalRow a (transportedSecondImage t x u v (affineCombination B ζ)) ∈
      N.add (linearBox Z A) := by
  rw [second_image_split, map_add]
  exact RationalInterval.add_mem hN (projected_linear_mem t x a B hζ hA)

theorem projected_third_mem {m : ℕ} (t : ℝ) (x u v w huv huw hvw : Space)
    (a : RationalVector) (B : Fin m → RationalVector)
    {Z A : Fin m → RationalInterval} {ζ : Fin m → ℝ} (hζ : ∀ j, ζ j ∈ Z j)
    (hA : ∀ j, rationalRow a (flowDerivative t x (rationalVector (B j))) ∈ A j)
    {N : RationalInterval}
    (hN : rationalRow a (transportedThirdImage t x u v w huv huw hvw 0) ∈ N) :
    rationalRow a (transportedThirdImage t x u v w huv huw hvw (affineCombination B ζ)) ∈
      N.add (linearBox Z A) := by
  rw [third_image_split, map_add]
  exact RationalInterval.add_mem hN (projected_linear_mem t x a B hζ hA)

end ABCFlow.FrameJetLinearCarry


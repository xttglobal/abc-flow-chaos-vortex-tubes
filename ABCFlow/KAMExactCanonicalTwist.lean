/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSharedCanonicalBounds

/-! Exact real interpretation of the shared canonical-jet and twist evaluator.
The raw derivatives, flux, area germ, normalization and oriented multiplier
belong to one actual neighborhood throughout. No numerical sign is assumed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.ExactCanonicalTwist
open LocalJet OrientedEllipticBasis NormalForm

structure Packet where
  A : Fin 2 → Plane
  H : Fin 3 → Plane
  K : Fin 4 → Plane

def second (G : Fin 6 → ℝ) (u v : Plane) : Plane :=
  ![G 1*u 0*v 0+G 2*(u 0*v 1+u 1*v 0),0]
def third (G : Fin 6 → ℝ) (w u v : Plane) : Plane :=
  ![G 3*w 0*u 0*v 0+G 4*(w 0*u 0*v 1+w 0*u 1*v 0+w 1*u 0*v 0)+
    G 5*(w 0*u 1*v 1+w 1*u 0*v 1+w 1*u 1*v 0),0]

def canonical (G : Fin 6 → ℝ) (P : Packet) : Packet :=
  let rho := G 0; let r := 1/rho
  let A : Fin 2 → Plane := ![![(P.A 0) 0,r*(P.A 0) 1],![rho*(P.A 1) 0,(P.A 1) 1]]
  let V : Fin 2 → Plane := ![r • P.A 0,P.A 1]
  let IH : Fin 3 → Plane := ![r^2 • P.H 0,r • P.H 1,P.H 2]
  let TH : Fin 3 → Plane := ![![r*(P.H 0) 0,r^2*(P.H 0) 1],
    ![(P.H 1) 0,r*(P.H 1) 1],![rho*(P.H 2) 0,(P.H 2) 1]]
  let TK : Fin 4 → Plane := ![![r^2*(P.K 0) 0,r^3*(P.K 0) 1],
    ![r*(P.K 1) 0,r^2*(P.K 1) 1],![(P.K 2) 0,r*(P.K 2) 1],
    ![rho*(P.K 3) 0,(P.K 3) 1]]
  let e00 := G 1*r^2; let e01 := G 2*r
  let H : Fin 3 → Plane := ![
    second G (V 0) (V 0)+TH 0-e00 • A 0,
    second G (V 0) (V 1)+TH 1-e01 • A 0,
    second G (V 1) (V 1)+TH 2]
  let E := fun a b => second G (IH a) (V b)
  let J := fun a b d => third G (V a) (V b) (V d)
  let K : Fin 4 → Plane := ![
    J 0 0 0+(3:ℝ) • E 0 0+TK 0-(3*e00) • H 0-(G 3*r^3) • A 0,
    J 0 0 1+E 0 1+(2:ℝ) • E 1 0+TK 1-e00 • H 1-(2*e01) • H 0-(G 4*r^2) • A 0,
    J 0 1 1+(2:ℝ) • E 1 1+E 2 0+TK 2-(2*e01) • H 1-(G 5*r) • A 0,
    J 1 1 1+(3:ℝ) • E 2 1+TK 3]
  ⟨A,H,K⟩

def hessianEval (H : Fin 3 → Plane) (u v : Plane) : Plane :=
  (u 0*v 0) • H 0+(u 0*v 1+u 1*v 0) • H 1+(u 1*v 1) • H 2
def cubicEval (K : Fin 4 → Plane) (u v w : Plane) : Plane :=
  (u 0*v 0*w 0) • K 0+
    (u 0*v 0*w 1+u 0*v 1*w 0+u 1*v 0*w 0) • K 1+
    (u 0*v 1*w 1+u 1*v 0*w 1+u 1*v 1*w 0) • K 2+
    (u 1*v 1*w 1) • K 3

def p (z : ℂ) : Plane := ![0,-z.im]
def q (B D : ℝ) (z : ℂ) : Plane := ![-B,z.re-D]
def coord (B D : ℝ) (z : ℂ) (v : Plane) : ℂ :=
  ⟨(z.re-D)*v 0+B*v 1,z.im*v 0⟩
def assemble (H : Fin 3 → ℂ) (K : Fin 4 → ℂ) : Fin 3 → ℂ :=
  ![(H 0-2*Complex.I*H 1-H 2)/8,(H 0+2*Complex.I*H 1-H 2)/8,
    (K 0-Complex.I*K 1+K 2-Complex.I*K 3)/16]

structure Evaluation where
  jet : Packet
  hContractions : Fin 3 → ℂ
  kContractions : Fin 4 → ℂ
  inputs : Fin 3 → ℂ
  sigma : ℝ
  g1 : ℝ
  g3 : ℝ
  signedTerms : Fin 3 → ℝ
  numerator : ℝ
  denominator : ℝ
  ratio : ℝ

def finish (J : Packet) (z : ℂ) : Evaluation :=
  let B := J.A 1 0; let D := J.A 1 1
  let U := p z; let V := q B D z
  let h := fun u v => coord B D z (hessianEval J.H u v)
  let k := fun u v w => coord B D z (cubicEval J.K u v w)
  let HC := ![h U U,h U V,h V V]
  let KC := ![k U U U,k U U V,k U V V,k V V V]
  let C := assemble HC KC
  let sigma := -B*z.im
  let g1 := Complex.normSq (z-1); let g3 := Complex.normSq (z^3-1)
  let terms := ![sigma*g1*g3*(star z*C 2).im,
    -(6*z.im*g3*Complex.normSq (C 0)),-(2*(z^3).im*g1*Complex.normSq (C 1))]
  let numerator := scaledTwistNumerator sigma z (C 0) (C 1) (C 2)
  let denominator := sigma^3*(g1*g3)
  ⟨J,HC,KC,C,sigma,g1,g3,terms,numerator,denominator,numerator/denominator⟩
def evaluate (G : Fin 6 → ℝ) (P : Packet) (z : ℂ) : Evaluation := finish (canonical G P) z

variable {c : Core} {m : Plane} {T : ℝ}

def actualPacket (N : AnalyticAreaReturnNeighborhood c m T) : Packet :=
  ⟨N.rawColumn,N.rawHessian,N.rawCubic⟩
def actualCanonical (N : AnalyticAreaReturnNeighborhood c m T) : Packet :=
  ⟨N.canonicalLinear,N.canonicalHessian,N.canonicalCubic⟩

theorem second_actual (u v : Plane) :
    second (FluxDensityBounds.values c m) u v=LocalJet.second (straighten c (m 0)) m u v := by
  rw [straighten_second_formula]
  rfl

theorem third_actual (u v w : Plane) :
    third (FluxDensityBounds.values c m) u v w=LocalJet.third (straighten c (m 0)) m u v w := by
  rw [straighten_third_formula]
  rfl

theorem canonical_actual (N : AnalyticAreaReturnNeighborhood c m T) :
    canonical (FluxDensityBounds.values c m) (actualPacket N)=actualCanonical N := by
  simp only [canonical,actualPacket,second_actual,third_actual]
  rfl

theorem matrix_actual (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (i j : Fin 2) :
    N.areaDerivativeMatrix i j=N.canonicalLinear j i := by
  simpa only [AnalyticAreaReturnNeighborhood.areaDerivativeMatrix,
    LinearMap.toMatrix'_apply,ContinuousLinearMap.coe_coe,fluxAxis] using
    congrFun (N.area_linear_canonical hm hA j) i

theorem hessian_actual (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (u v : Plane) :
    hessianEval N.canonicalHessian u v=
      LocalJet.second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v := by
  rw [PlaneTensor.second_evaluation (N.regular _ N.core_in_domain).1]
  have h0 := N.area_hessian_canonical hm hA 0
  have h1 := N.area_hessian_canonical hm hA 1
  have h2 := N.area_hessian_canonical hm hA 2
  change LocalJet.second _ _ (fluxAxis 0) (fluxAxis 0)=_ at h0
  change LocalJet.second _ _ (fluxAxis 0) (fluxAxis 1)=_ at h1
  change LocalJet.second _ _ (fluxAxis 1) (fluxAxis 1)=_ at h2
  rw [h0,h1,h2]
  rfl

theorem cubic_actual (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (u v w : Plane) :
    cubicEval N.canonicalCubic u v w=
      LocalJet.third (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v w := by
  rw [PlaneTensor.third_evaluation (N.regular _ N.core_in_domain).1]
  obtain ⟨h0,h1,h2,h3⟩ := N.area_cubic_canonical hm hA
  rw [h0,h1,h2,h3]
  rfl

theorem p_actual (M : Mat2) (z : ℂ) : p z=unscaledInverse M z 1 := by
  simp [p,unscaledInverse]
theorem q_actual (M : Mat2) (z : ℂ) : q (M 0 1) (M 1 1) z=unscaledInverse M z Complex.I := by
  simp [q,unscaledInverse]
theorem coord_actual (M : Mat2) (z : ℂ) (v : Plane) :
    coord (M 0 1) (M 1 1) z v=unscaledCoordinate M z v := by
  apply Complex.ext <;> simp [coord,unscaledCoordinate]

theorem finish_inputs (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (z : ℂ) :
    (finish (actualCanonical N) z).inputs=N.unnormalizedTwistInputs z := by
  have hb := matrix_actual N hm hA 0 1
  have hd := matrix_actual N hm hA 1 1
  dsimp only [finish,actualCanonical]
  simp only [← hb,← hd,p_actual N.areaDerivativeMatrix,q_actual,
    hessian_actual N hm hA,cubic_actual N hm hA,coord_actual]
  rfl

theorem finish_sigma (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (z : ℂ) :
    (finish (actualCanonical N) z).sigma=sigma N.areaDerivativeMatrix z := by
  change -N.canonicalLinear 1 0*z.im = -N.areaDerivativeMatrix 0 1*z.im
  rw [matrix_actual N hm hA]

theorem finish_numerator (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (z : ℂ) :
    (finish (actualCanonical N) z).numerator=N.actualTwistNumerator z := by
  change scaledTwistNumerator (finish (actualCanonical N) z).sigma z
    ((finish (actualCanonical N) z).inputs 0) ((finish (actualCanonical N) z).inputs 1)
    ((finish (actualCanonical N) z).inputs 2)=_
  rw [finish_sigma N hm hA,finish_inputs N hm hA]
  rfl

theorem evaluate_inputs (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (z : ℂ) :
    (evaluate (FluxDensityBounds.values c m) (actualPacket N) z).inputs=N.unnormalizedTwistInputs z := by
  rw [evaluate,canonical_actual]
  exact finish_inputs N hm hA z

theorem evaluate_numerator (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m) (z : ℂ) :
    (evaluate (FluxDensityBounds.values c m) (actualPacket N) z).numerator=N.actualTwistNumerator z := by
  rw [evaluate,canonical_actual]
  exact finish_numerator N hm hA z

theorem evaluate_ratio (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hA : AnalyticAt ℝ N.returnMap m)
    (hdet : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (he : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (hnorm : ‖z‖=1)
    (hd : ∀ j : Fin 8, NormalForm.denominator z j ≠ 0) :
    (evaluate (FluxDensityBounds.values c m) (actualPacket N) z).ratio=
      twistExpression z (N.normalizedCoefficients z) := by
  rw [evaluate,canonical_actual]
  change (finish (actualCanonical N) z).numerator /
    ((finish (actualCanonical N) z).sigma^3*(Complex.normSq (z-1)*Complex.normSq (z^3-1)))=_
  rw [finish_numerator N hm hA,finish_sigma N hm hA]
  apply (div_eq_iff (mul_pos (pow_pos hσ 3) (twist_gap_product_pos z hnorm hd)).ne').mpr
  rw [mul_comm]
  exact (N.actualTwistNumerator_identity hdet z he hσ hnorm hd).symm

end ABCFlow.KAM.ExactCanonicalTwist

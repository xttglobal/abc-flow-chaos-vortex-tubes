/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PlaneTensorBounds
import ABCFlow.KAMCanonicalAreaBounds
import ABCFlow.KAMUnnormalizedTwist
import ABCFlow.RationalComplexBox

/-! Finite bounds for actual unscaled contractions. The packet and multiplier
memberships remain explicit; this module creates no concrete jet certificate. -/
set_option autoImplicit false
namespace ABCFlow.KAM.UnnormalizedInputBounds
open LocalJet OrientedEllipticBasis FluxJetBounds CanonicalPacketBounds PlaneTensor
variable {c : Core} {m : Plane} {T : ℝ}

def pBox (Z : RationalComplexBox) : PlaneBox := ![RationalInterval.point 0,Z.im.neg]
def qBox (B D : RationalInterval) (Z : RationalComplexBox) : PlaneBox :=
  ![B.neg,Z.re.add D.neg]
def coordBox (B D : RationalInterval) (Z : RationalComplexBox) (V : PlaneBox) :
    RationalComplexBox :=
  ⟨((Z.re.add D.neg).mul (V 0)).add (B.mul (V 1)),Z.im.mul (V 0)⟩

theorem pBox_mem (M : Mat2) {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z) :
    FluxJetBounds.Mem (unscaledInverse M z 1) (pBox Z) := by
  intro i
  fin_cases i
  · simpa [unscaledInverse,pBox] using RationalInterval.mem_point 0
  · simpa [unscaledInverse,pBox] using RationalInterval.neg_mem hz.2

theorem qBox_mem {M : Mat2} {z : ℂ} {B D : RationalInterval} {Z : RationalComplexBox}
    (hb : M 0 1 ∈ B) (hd : M 1 1 ∈ D) (hz : z ∈ Z) :
    FluxJetBounds.Mem (unscaledInverse M z Complex.I) (qBox B D Z) := by
  intro i
  fin_cases i
  · simpa [unscaledInverse,qBox] using RationalInterval.neg_mem hb
  · simpa [unscaledInverse,qBox,sub_eq_add_neg] using
      RationalInterval.add_mem hz.1 (RationalInterval.neg_mem hd)

theorem coordBox_mem {M : Mat2} {z : ℂ} {v : Plane}
    {B D : RationalInterval} {Z : RationalComplexBox} {V : PlaneBox}
    (hb : M 0 1 ∈ B) (hd : M 1 1 ∈ D) (hz : z ∈ Z) (hv : FluxJetBounds.Mem v V) :
    unscaledCoordinate M z v ∈ coordBox B D Z V := by
  constructor
  · simpa [unscaledCoordinate,coordBox,RationalComplexBox.Mem,Complex.mul_re,
      sub_eq_add_neg] using RationalInterval.add_mem
      (RationalInterval.mul_mem (RationalInterval.add_mem hz.1 (RationalInterval.neg_mem hd)) (hv 0))
      (RationalInterval.mul_mem hb (hv 1))
  · simpa [unscaledCoordinate,coordBox,RationalComplexBox.Mem,Complex.mul_im] using
      RationalInterval.mul_mem hz.2 (hv 0)

def iBox (X : RationalComplexBox) : RationalComplexBox := ⟨X.im.neg,X.re⟩
theorem iBox_mem {X : RationalComplexBox} {x : ℂ} (hx : x ∈ X) :
    Complex.I*x ∈ iBox X := by
  constructor
  · simpa [iBox,Complex.mul_re] using RationalInterval.neg_mem hx.2
  · simpa [iBox,Complex.mul_im] using hx.1

def scaleComplex (q : ℚ) (X : RationalComplexBox) : RationalComplexBox :=
  X.realScale (RationalInterval.point q)
theorem scaleComplex_mem (q : ℚ) {X : RationalComplexBox} {x : ℂ} (hx : x ∈ X) :
    (q:ℂ)*x ∈ scaleComplex q X := by
  simpa only [scaleComplex,Complex.real_smul,Complex.ofReal_ratCast] using
    RationalComplexBox.realScale_mem hx (RationalInterval.mem_point q)

/-- H order pp,pq,qq; K order ppp,ppq,pqq,qqq. Output c20,c02,d21. -/
def assemble (H : Fin 3 → RationalComplexBox) (K : Fin 4 → RationalComplexBox) :
    Fin 3 → RationalComplexBox :=
  ![scaleComplex (1/8) (((H 0).add (scaleComplex 2 (iBox (H 1))).neg).add (H 2).neg),
    scaleComplex (1/8) (((H 0).add (scaleComplex 2 (iBox (H 1)))).add (H 2).neg),
    scaleComplex (1/16) (((((K 0).add (iBox (K 1)).neg).add (K 2))).add (iBox (K 3)).neg)]

theorem assemble_mem {H : Fin 3 → RationalComplexBox} {K : Fin 4 → RationalComplexBox}
    {h : Fin 3 → ℂ} {k : Fin 4 → ℂ} (hh : ∀j,h j ∈ H j) (hk : ∀j,k j ∈ K j) (j : Fin 3) :
    ![(h 0-2*Complex.I*h 1-h 2)/8,(h 0+2*Complex.I*h 1-h 2)/8,
      (k 0-Complex.I*k 1+k 2-Complex.I*k 3)/16] j ∈ assemble H K j := by
  have h2 := scaleComplex_mem 2 (iBox_mem (hh 1))
  have h0 := scaleComplex_mem (1/8) (RationalComplexBox.add_mem
    (RationalComplexBox.add_mem (hh 0) (RationalComplexBox.neg_mem h2))
    (RationalComplexBox.neg_mem (hh 2)))
  have h1 := scaleComplex_mem (1/8) (RationalComplexBox.add_mem
    (RationalComplexBox.add_mem (hh 0) h2) (RationalComplexBox.neg_mem (hh 2)))
  have h3 := scaleComplex_mem (1/16) (RationalComplexBox.add_mem
    (RationalComplexBox.add_mem
      (RationalComplexBox.add_mem (hk 0) (RationalComplexBox.neg_mem (iBox_mem (hk 1)))) (hk 2))
    (RationalComplexBox.neg_mem (iBox_mem (hk 3))))
  fin_cases j
  · convert h0 using 1 <;> first | rfl | (push_cast; ring)
  · convert h1 using 1 <;> first | rfl | (push_cast; ring)
  · convert h3 using 1 <;> first | rfl | (push_cast; ring)

def hContractions (n : ℕ) (c : Core) (P : Packet) (Z : RationalComplexBox) :
    Fin 3 → RationalComplexBox :=
  let B := linearColumns n c P 1 0; let D := linearColumns n c P 1 1
  let p := pBox Z; let q := qBox B D Z; let H := hessianBoxes n c P
  ![coordBox B D Z (hessianEvalBox H p p),coordBox B D Z (hessianEvalBox H p q),
    coordBox B D Z (hessianEvalBox H q q)]
def kContractions (n : ℕ) (c : Core) (P : Packet) (Z : RationalComplexBox) :
    Fin 4 → RationalComplexBox :=
  let B := linearColumns n c P 1 0; let D := linearColumns n c P 1 1
  let p := pBox Z; let q := qBox B D Z; let K := cubicBoxes n c P
  ![coordBox B D Z (cubicEvalBox K p p p),coordBox B D Z (cubicEvalBox K p p q),
    coordBox B D Z (cubicEvalBox K p q q),coordBox B D Z (cubicEvalBox K q q q)]
def inputBoxes (n : ℕ) (c : Core) (P : Packet) (Z : RationalComplexBox) :
    Fin 3 → RationalComplexBox := assemble (hContractions n c P Z) (kContractions n c P Z)

theorem matrix_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) (i j : Fin 2) :
    N.areaDerivativeMatrix i j ∈ linearColumns n c P j i := by
  simpa only [AnalyticAreaReturnNeighborhood.areaDerivativeMatrix,
    LinearMap.toMatrix'_apply,ContinuousLinearMap.coe_coe,fluxAxis] using
    actual_linear_mem n N hm hA hP j i

theorem inputBoxes_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : Packet} (hP : P.Mem N) {z : ℂ} {Z : RationalComplexBox} (hz : z ∈ Z) (j : Fin 3) :
    N.unnormalizedTwistInputs z j ∈ inputBoxes n c P Z j := by
  let M := N.areaDerivativeMatrix
  let p := unscaledInverse M z 1
  let q := unscaledInverse M z Complex.I
  let H := fun u v => unscaledCoordinate M z
    (second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v)
  let K := fun u v w => unscaledCoordinate M z
    (third (N.areaReturn : Plane → Plane) (straighten c (m 0) m) u v w)
  have hb := matrix_mem n N hm hA hP 0 1
  have hd := matrix_mem n N hm hA hP 1 1
  have hp := pBox_mem M hz
  have hq := qBox_mem hb hd hz
  have ha : AnalyticAt ℝ (N.areaReturn : Plane → Plane) (straighten c (m 0) m) :=
    (N.regular _ N.core_in_domain).1
  have h00 := actual_hessian_mem n N hm hA hP 0
  have h01 := actual_hessian_mem n N hm hA hP 1
  have h11 := actual_hessian_mem n N hm hA hP 2
  obtain ⟨h000,h001,h011,h111⟩ := actual_cubic_mem n N hm hA hP
  have hh : ∀j, ![H p p,H p q,H q q] j ∈ hContractions n c P Z j := by
    intro j
    fin_cases j
    · exact coordBox_mem hb hd hz (hessianEvalBox_mem ha h00 h01 h11 hp hp)
    · exact coordBox_mem hb hd hz (hessianEvalBox_mem ha h00 h01 h11 hp hq)
    · exact coordBox_mem hb hd hz (hessianEvalBox_mem ha h00 h01 h11 hq hq)
  have hk : ∀j, ![K p p p,K p p q,K p q q,K q q q] j ∈ kContractions n c P Z j := by
    intro j
    fin_cases j
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem ha h000 h001 h011 h111 hp hp hp)
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem ha h000 h001 h011 h111 hp hp hq)
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem ha h000 h001 h011 h111 hp hq hq)
    · exact coordBox_mem hb hd hz (cubicEvalBox_mem ha h000 h001 h011 h111 hq hq hq)
  exact assemble_mem hh hk j

end ABCFlow.KAM.UnnormalizedInputBounds


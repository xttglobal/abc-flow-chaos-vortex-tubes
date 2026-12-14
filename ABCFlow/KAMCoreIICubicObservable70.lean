/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetFinal198Actual
import ABCFlow.FramedCubicObservable
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000
noncomputable section
namespace ABCFlow.KAMCoreIICubicObservable70
open KAMCoreIIJetStep70 ScaledJetChecker FramedCubicObservable
def weight_k000 : RationalVector := ![(49837927493/1099511627776),(175632381987/1099511627776),(384711165747/1099511627776)]
def prior_k000 : RationalVector := weightedRow ![(25479461887/549755813888),(84328452225/549755813888),(386472607041/1099511627776)] KAMCoreIIC0.Family.step69.inverse
def increment_k000 : RationalInterval := ⟨(142866341706409/1099511627776),(71433181643857/549755813888)⟩
def integer_k000 : Fin 3 → ℤ := ![-203605702876610104401590766066013948492112852435861504,-20263722172753456978188427254455551627849117209198592,423722139774475720211494165256980154691067493366628352]
def scale_k000 : ℕ := 1351154029093198213735813229116118783498744294279773075
theorem row_k000 : weightedRow weight_k000 context.step.inverse =
    fun j => (integer_k000 j : ℚ)/(scale_k000 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k000 :
    (candidate context certificate.third000 input.k000 weight_k000 prior_k000).Included increment_k000 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k000 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k000S)) (rationalTable d (arrayTable k000C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k000 (arrayTable k000S) (arrayTable k000C)
    (by decide : 0 < scale_k000) (by decide : 0 < d) (ScaledInterval.point 1) (by decide : 0 < 16)
    (weightedRow weight_k000 context.step.inverse) row_k000 _ _ _ _).mpr
  rw [← ScaledProjectedPointOne.polynomial_eq]
  decide +kernel
theorem sound_k000 {ξ : Fin 2 → ℝ} {y : Space} {j : SourceJet3}
    (hy : context.step.input.MemAt ξ y)
    (hj : input.Mem context.step.input.remainderFrame j) :
    rationalRow (weightedRow weight_k000 context.step.inverse)
      (SourceJet3.advance (context.step.position.time : ℝ) y j).k000 -
      rationalRow prior_k000 j.k000 ∈ increment_k000 := by
  obtain ⟨hu,hv,h00,h01,h11,h000,h001,h011,h111⟩ := hj
  exact RationalInterval.mem_of_included gate_k000
    (FramedCubicObservable.sound context context_accepted certificate.third000 rfl k000_valid
      weight_k000 prior_k000 hy hu hu hu h00 h00 h00 h000)
def weight_k001 : RationalVector := ![(-230272157735/549755813888),(-543910209043/549755813888),(-5319192341151/1099511627776)]
def prior_k001 : RationalVector := weightedRow ![(-470903262781/1099511627776),(-1042180099807/1099511627776),(-2676926791503/549755813888)] KAMCoreIIC0.Family.step69.inverse
def increment_k001 : RationalInterval := ⟨(-527061414094403/1099511627776),(-263530662460039/549755813888)⟩
def integer_k001 : Fin 3 → ℤ := ![1798449632871267312934482850288883556836128393053863936,1199718629845830203692041658299325968017096989779427328,-5705787777582338327116515013575182379700658756890656768]
def scale_k001 : ℕ := 1351154029093198213735813229116118783498744294279773075
theorem row_k001 : weightedRow weight_k001 context.step.inverse =
    fun j => (integer_k001 j : ℚ)/(scale_k001 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k001 :
    (candidate context certificate.third001 input.k001 weight_k001 prior_k001).Included increment_k001 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k001 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k001S)) (rationalTable d (arrayTable k001C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k001 (arrayTable k001S) (arrayTable k001C)
    (by decide : 0 < scale_k001) (by decide : 0 < d) (ScaledInterval.point 1) (by decide : 0 < 16)
    (weightedRow weight_k001 context.step.inverse) row_k001 _ _ _ _).mpr
  rw [← ScaledProjectedPointOne.polynomial_eq]
  decide +kernel
theorem sound_k001 {ξ : Fin 2 → ℝ} {y : Space} {j : SourceJet3}
    (hy : context.step.input.MemAt ξ y)
    (hj : input.Mem context.step.input.remainderFrame j) :
    rationalRow (weightedRow weight_k001 context.step.inverse)
      (SourceJet3.advance (context.step.position.time : ℝ) y j).k001 -
      rationalRow prior_k001 j.k001 ∈ increment_k001 := by
  obtain ⟨hu,hv,h00,h01,h11,h000,h001,h011,h111⟩ := hj
  exact RationalInterval.mem_of_included gate_k001
    (FramedCubicObservable.sound context context_accepted certificate.third001 rfl k001_valid
      weight_k001 prior_k001 hy hu hu hv h00 h01 h01 h001)
def weight_k011 : RationalVector := ![(785881702503/549755813888),(2551136538683/1099511627776),(5495512927991/274877906944)]
def prior_k011 : RationalVector := weightedRow ![(803558409989/549755813888),(609053530659/274877906944),(22140241724363/1099511627776)] KAMCoreIIC0.Family.step69.inverse
def increment_k011 : RationalInterval := ⟨(720597380685745/1099511627776),(90074687064481/137438953472)⟩
def integer_k011 : Fin 3 → ℤ := ![-5957610198078725600727103047672169698958644108298027008,-6291682592084708666671685146977605272192306681134710784,23358084121945652302054794358723408783237502493593698304]
def scale_k011 : ℕ := 1351154029093198213735813229116118783498744294279773075
theorem row_k011 : weightedRow weight_k011 context.step.inverse =
    fun j => (integer_k011 j : ℚ)/(scale_k011 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k011 :
    (candidate context certificate.third011 input.k011 weight_k011 prior_k011).Included increment_k011 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k011 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k011S)) (rationalTable d (arrayTable k011C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k011 (arrayTable k011S) (arrayTable k011C)
    (by decide : 0 < scale_k011) (by decide : 0 < d) (ScaledInterval.point 1) (by decide : 0 < 16)
    (weightedRow weight_k011 context.step.inverse) row_k011 _ _ _ _).mpr
  rw [← ScaledProjectedPointOne.polynomial_eq]
  decide +kernel
theorem sound_k011 {ξ : Fin 2 → ℝ} {y : Space} {j : SourceJet3}
    (hy : context.step.input.MemAt ξ y)
    (hj : input.Mem context.step.input.remainderFrame j) :
    rationalRow (weightedRow weight_k011 context.step.inverse)
      (SourceJet3.advance (context.step.position.time : ℝ) y j).k011 -
      rationalRow prior_k011 j.k011 ∈ increment_k011 := by
  obtain ⟨hu,hv,h00,h01,h11,h000,h001,h011,h111⟩ := hj
  exact RationalInterval.mem_of_included gate_k011
    (FramedCubicObservable.sound context context_accepted certificate.third011 rfl k011_valid
      weight_k011 prior_k011 hy hu hv hv h01 h01 h11 h011)
def weight_k111 : RationalVector := ![(-1013195749577/549755813888),(-298072355839/274877906944),(-17626027187669/549755813888)]
def prior_k111 : RationalVector := weightedRow ![(-2071970788847/1099511627776),(-1091657457/1073741824),(-17764013834493/549755813888)] KAMCoreIIC0.Family.step69.inverse
def increment_k111 : RationalInterval := ⟨(-208551656433065/549755813888),(-208551626573111/549755813888)⟩
def integer_k111 : Fin 3 → ℤ := ![7355495138000910058316602164328624561766002741208940544,12078293004490809017922120812431358828868832841865101312,-37128362994501608743757237315896554030492431431470415872]
def scale_k111 : ℕ := 1351154029093198213735813229116118783498744294279773075
theorem row_k111 : weightedRow weight_k111 context.step.inverse =
    fun j => (integer_k111 j : ℚ)/(scale_k111 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k111 :
    (candidate context certificate.third111 input.k111 weight_k111 prior_k111).Included increment_k111 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k111 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k111S)) (rationalTable d (arrayTable k111C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k111 (arrayTable k111S) (arrayTable k111C)
    (by decide : 0 < scale_k111) (by decide : 0 < d) (ScaledInterval.point 1) (by decide : 0 < 16)
    (weightedRow weight_k111 context.step.inverse) row_k111 _ _ _ _).mpr
  rw [← ScaledProjectedPointOne.polynomial_eq]
  decide +kernel
theorem sound_k111 {ξ : Fin 2 → ℝ} {y : Space} {j : SourceJet3}
    (hy : context.step.input.MemAt ξ y)
    (hj : input.Mem context.step.input.remainderFrame j) :
    rationalRow (weightedRow weight_k111 context.step.inverse)
      (SourceJet3.advance (context.step.position.time : ℝ) y j).k111 -
      rationalRow prior_k111 j.k111 ∈ increment_k111 := by
  obtain ⟨hu,hv,h00,h01,h11,h000,h001,h011,h111⟩ := hj
  exact RationalInterval.mem_of_included gate_k111
    (FramedCubicObservable.sound context context_accepted certificate.third111 rfl k111_valid
      weight_k111 prior_k111 hy hv hv hv h11 h11 h11 h111)
end ABCFlow.KAMCoreIICubicObservable70

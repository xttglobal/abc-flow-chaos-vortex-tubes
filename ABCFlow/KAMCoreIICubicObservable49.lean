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
namespace ABCFlow.KAMCoreIICubicObservable49
open KAMCoreIIJetStep49 ScaledJetChecker FramedCubicObservable
def weight_k000 : RationalVector := ![(161631297061/1099511627776),(44710045361/1099511627776),(326966355515/1099511627776)]
def prior_k000 : RationalVector := weightedRow ![(173256766873/1099511627776),(4558653007/137438953472),(314487575069/1099511627776)] KAMCoreIIC0.Family.step48.inverse
def increment_k000 : RationalInterval := ⟨(-28161622663/274877906944),(-112646302221/1099511627776)⟩
def integer_k000 : Fin 3 → ℤ := ![18983429217760565224252557782475664711842078288248832,-13688752606013586667475672229956283440851276139331584,60977949484634074733461625683600593163056673983299584]
def scale_k000 : ℕ := 284716427177063448804812138381435112494750650092280341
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
def weight_k001 : RationalVector := ![(-746804480111/549755813888),(-97043840245/1099511627776),(-4028642968687/1099511627776)]
def prior_k001 : RationalVector := weightedRow ![(-1601038067049/1099511627776),(-11878490311/549755813888),(-120135897965/34359738368)] KAMCoreIIC0.Family.step48.inverse
def increment_k001 : RationalInterval := ⟨(-9613690075165/1099511627776),(-9613688792491/1099511627776)⟩
def integer_k001 : Fin 3 → ℤ := ![-908548832176869652921778023489708643938325624325144576,712635208555768255620011828472106931828075428573609984,-1938990309405101496011442486454746768391094147680305152]
def scale_k001 : ℕ := 854149281531190346414436415144305337484251950276841023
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
def weight_k011 : RationalVector := ![(5097446274375/1099511627776),(-177416128937/549755813888),(1991864662315/137438953472)]
def prior_k011 : RationalVector := weightedRow ![(1366021118539/274877906944),(-598730351183/1099511627776),(15156251815639/1099511627776)] KAMCoreIIC0.Family.step48.inverse
def increment_k011 : RationalInterval := ⟨(36971037682189/1099511627776),(9242760139511/274877906944)⟩
def integer_k011 : Fin 3 → ℤ := ![3930349782176953064644594124369853565899608618040557568,-3155102987572550228979425958378540687546677915057127424,7156812551564105523930795471027616742294075949709524992]
def scale_k011 : ℕ := 854149281531190346414436415144305337484251950276841023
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
def weight_k111 : RationalVector := ![(-6571868109969/1099511627776),(847989436253/549755813888),(-12245087788059/549755813888)]
def prior_k111 : RationalVector := weightedRow ![(-1761138841541/274877906944),(499799489967/274877906944),(-11608012849315/549755813888)] KAMCoreIIC0.Family.step48.inverse
def increment_k111 : RationalInterval := ⟨(-46796253646949/1099511627776),(-365595712735/8589934592)⟩
def integer_k111 : Fin 3 → ℤ := ![-6564937166120782403598986218305803105670072307149963264,5372957659722641514169164611836046684653848352109363200,-10200613304451826566669081786174905020387730649002541056]
def scale_k111 : ℕ := 854149281531190346414436415144305337484251950276841023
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
end ABCFlow.KAMCoreIICubicObservable49

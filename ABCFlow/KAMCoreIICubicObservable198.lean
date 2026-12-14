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
namespace ABCFlow.KAMCoreIICubicObservable198
open KAMCoreIIJetStep198 ScaledJetChecker FramedCubicObservable
def weight_k000 : RationalVector := ![(86053143959/549755813888),(299128411561/549755813888),(-509288033037/549755813888)]
def prior_k000 : RationalVector := weightedRow ![(173030892397/1099511627776),(595511978087/1099511627776),(-1017735336663/1099511627776)] KAMCoreIIC0.Family.step197.inverse
def increment_k000 : RationalInterval := ⟨(-70246820735617/549755813888),(-140492718987647/1099511627776)⟩
def integer_k000 : Fin 3 → ℤ := ![8942373182295385877064251565699247014924329950347264,-2672738303932260832436359378612431519222058685661184,-6825176665777673339878733162201728136246772969078784]
def scale_k000 : ℕ := 13052973878411801933785229755438335791888513649716565
theorem row_k000 : weightedRow weight_k000 context.step.inverse =
    fun j => (integer_k000 j : ℚ)/(scale_k000 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k000 :
    (candidate context certificate.third000 input.k000 weight_k000 prior_k000).Included increment_k000 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k000 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k000S)) (rationalTable d (arrayTable k000C)))
    ((ScaledInterval.point 1086462633).toRational 100000000000)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k000 (arrayTable k000S) (arrayTable k000C)
    (by decide : 0 < scale_k000) (by decide : 0 < d) (ScaledInterval.point 1086462633) (by decide : 0 < 100000000000)
    (weightedRow weight_k000 context.step.inverse) row_k000 _ _ _ _).mpr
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
def weight_k001 : RationalVector := ![(-49700208593/34359738368),(-587158868413/137438953472),(7478140888807/1099511627776)]
def prior_k001 : RationalVector := weightedRow ![(-1598950797063/1099511627776),(-1168112382107/274877906944),(7471586113665/1099511627776)] KAMCoreIIC0.Family.step197.inverse
def increment_k001 : RationalInterval := ⟨(30093415499385/137438953472),(120374502271933/549755813888)⟩
def integer_k001 : Fin 3 → ℤ := ![-21761594219440970664649404467572757640373205122531328,7699014390518968944968225292434893396055970464186368,17753058475246198960495775434962242176429015603396608]
def scale_k001 : ℕ := 4350991292803933977928409918479445263962837883238855
theorem row_k001 : weightedRow weight_k001 context.step.inverse =
    fun j => (integer_k001 j : ℚ)/(scale_k001 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k001 :
    (candidate context certificate.third001 input.k001 weight_k001 prior_k001).Included increment_k001 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k001 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k001S)) (rationalTable d (arrayTable k001C)))
    ((ScaledInterval.point 1086462633).toRational 100000000000)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k001 (arrayTable k001S) (arrayTable k001C)
    (by decide : 0 < scale_k001) (by decide : 0 < d) (ScaledInterval.point 1086462633) (by decide : 0 < 100000000000)
    (weightedRow weight_k001 context.step.inverse) row_k001 _ _ _ _).mpr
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
def weight_k011 : RationalVector := ![(5427801249187/1099511627776),(889208294991/68719476736),(-10661886331545/549755813888)]
def prior_k011 : RationalVector := weightedRow ![(1364240239657/274877906944),(14143800188237/1099511627776),(-10652018733391/549755813888)] KAMCoreIIC0.Family.step197.inverse
def increment_k011 : RationalInterval := ⟨(-186835496105271/1099511627776),(-186834325056075/1099511627776)⟩
def integer_k011 : Fin 3 → ℤ := ![555459436671594041794533518697334268379306874685865984,-226054059352491718951326966463900504619431029388263424,-481418592733010737007698261279057064927601073164304384]
def scale_k011 : ℕ := 39158921635235405801355689266315007375665540949149695
theorem row_k011 : weightedRow weight_k011 context.step.inverse =
    fun j => (integer_k011 j : ℚ)/(scale_k011 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k011 :
    (candidate context certificate.third011 input.k011 weight_k011 prior_k011).Included increment_k011 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k011 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k011S)) (rationalTable d (arrayTable k011C)))
    ((ScaledInterval.point 1086462633).toRational 100000000000)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k011 (arrayTable k011S) (arrayTable k011C)
    (by decide : 0 < scale_k011) (by decide : 0 < d) (ScaledInterval.point 1086462633) (by decide : 0 < 100000000000)
    (weightedRow weight_k011 context.step.inverse) row_k011 _ _ _ _).mpr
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
def weight_k111 : RationalVector := ![(-6997777321565/1099511627776),(-15086265902051/1099511627776),(2489118657143/137438953472)]
def prior_k111 : RationalVector := weightedRow ![(-1758842848505/274877906944),(-14980700254495/1099511627776),(19892263131079/1099511627776)] KAMCoreIIC0.Family.step197.inverse
def increment_k111 : RationalInterval := ⟨(45171475144081/1099511627776),(5646469011849/137438953472)⟩
def integer_k111 : Fin 3 → ℤ := ![-512193584372682075013479889456700195832532950912466944,272618196732340140197547381246298853263920704770146304,505349088523693353991543669911305786185442858944036864]
def scale_k111 : ℕ := 39158921635235405801355689266315007375665540949149695
theorem row_k111 : weightedRow weight_k111 context.step.inverse =
    fun j => (integer_k111 j : ℚ)/(scale_k111 : ℚ) := by
  funext j; fin_cases j <;> decide +kernel
theorem gate_k111 :
    (candidate context certificate.third111 input.k111 weight_k111 prior_k111).Included increment_k111 := by
  change ((((TransportedProjectedChecker.polynomial 12 (weightedRow weight_k111 context.step.inverse)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k111S)) (rationalTable d (arrayTable k111C)))
    ((ScaledInterval.point 1086462633).toRational 100000000000)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 integer_k111 (arrayTable k111S) (arrayTable k111C)
    (by decide : 0 < scale_k111) (by decide : 0 < d) (ScaledInterval.point 1086462633) (by decide : 0 < 100000000000)
    (weightedRow weight_k111 context.step.inverse) row_k111 _ _ _ _).mpr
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
end ABCFlow.KAMCoreIICubicObservable198

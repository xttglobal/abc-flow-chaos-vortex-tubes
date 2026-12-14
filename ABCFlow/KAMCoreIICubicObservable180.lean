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
namespace ABCFlow.KAMCoreIICubicObservable180
open KAMCoreIIJetStep180 ScaledJetChecker FramedCubicObservable
def weight_k000 : RationalVector := ![(211571974111/1099511627776),(531233350373/1099511627776),(-84902882023/1099511627776)]
def prior_k000 : RationalVector := weightedRow ![(212036095431/1099511627776),(247679730655/549755813888),(-20527980977/549755813888)] KAMCoreIIC0.Family.step179.inverse
def increment_k000 : RationalInterval := ⟨(-7964988850837/137438953472),(-63718608023467/1099511627776)⟩
def integer_k000 : Fin 3 → ℤ := ![132525799367221781716469120112745505086529998138368,-159878741115353404836366371740311519683583076836352,-126568211767740892134098392247316583501735553018880]
def scale_k000 : ℕ := 617046343939549570301064255965672104532003206006921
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
def weight_k001 : RationalVector := ![(-1955102767795/1099511627776),(-1882691891537/549755813888),(637506393659/1099511627776)]
def prior_k001 : RationalVector := weightedRow ![(-979695819335/549755813888),(-3487167123493/1099511627776),(337845593659/1099511627776)] KAMCoreIIC0.Family.step179.inverse
def increment_k001 : RationalInterval := ⟨(26991272396009/274877906944),(107967424739075/1099511627776)⟩
def integer_k001 : Fin 3 → ℤ := ![-2520372575158026713052586996866543577411828083046912,3666699507975339316633956657567170888826033552973312,2967299438703917640423682353872405277259940650056192]
def scale_k001 : ℕ := 1851139031818648710903192767897016313596009618020763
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
def weight_k011 : RationalVector := ![(1668112535663/274877906944),(5184347762351/549755813888),(-1856542514689/1099511627776)]
def prior_k011 : RationalVector := weightedRow ![(6687087366613/1099511627776),(4767416142341/549755813888),(-1062849979361/1099511627776)] KAMCoreIIC0.Family.step179.inverse
def increment_k011 : RationalInterval := ⟨(-39877489046649/549755813888),(-4984587868821/68719476736)⟩
def integer_k011 : Fin 3 → ℤ := ![6098149491653108693000268846534035721590582769929216,-10852485059429396013440042699247489740401677099336704,-8951779407885567232365354697740409522239514204916736]
def scale_k011 : ℕ := 1851139031818648710903192767897016313596009618020763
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
def weight_k111 : RationalVector := ![(-4301218683581/549755813888),(-8887044848149/1099511627776),(908671400187/549755813888)]
def prior_k111 : RationalVector := weightedRow ![(-8621308366519/1099511627776),(-1002596017507/137438953472),(1207502352543/1099511627776)] KAMCoreIIC0.Family.step179.inverse
def increment_k111 : RationalInterval := ⟨(3895631761927/274877906944),(15582841649203/1099511627776)⟩
def integer_k111 : Fin 3 → ℤ := ![-3342397821963466337735977028316282509464180925276672,10992200522844163700685600222178596904358801761588736,9419538657125119534582859644854309255197682015527424]
def scale_k111 : ℕ := 1851139031818648710903192767897016313596009618020763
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
end ABCFlow.KAMCoreIICubicObservable180

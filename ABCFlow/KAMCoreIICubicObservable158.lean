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
namespace ABCFlow.KAMCoreIICubicObservable158
open KAMCoreIIJetStep158 ScaledJetChecker FramedCubicObservable
def weight_k000 : RationalVector := ![(145720975903/1099511627776),(16858997195/1099511627776),(462817752793/1099511627776)]
def prior_k000 : RationalVector := weightedRow ![(36031557381/274877906944),(2923166459/549755813888),(59731244419/137438953472)] KAMCoreIIC0.Family.step157.inverse
def increment_k000 : RationalInterval := ⟨(155677474720021/1099511627776),(77839017366897/549755813888)⟩
def integer_k000 : Fin 3 → ℤ := ![134903986684414023025456801398463822393093171723632640,-442241868973541415190766100503983518077822145597014016,202548941812330082216229016509425359456551537381212160]
def scale_k000 : ℕ := 1638362853307427120237241005165460942168467932661310527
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
def weight_k001 : RationalVector := ![(-673292113743/549755813888),(10419818151/68719476736),(-2330478499351/1099511627776)]
def prior_k001 : RationalVector := weightedRow ![(-665923715655/549755813888),(8038986589/34359738368),(-2376117984569/1099511627776)] KAMCoreIIC0.Family.step157.inverse
def increment_k001 : RationalInterval := ⟨(-248201164446479/1099511627776),(-124100194027013/549755813888)⟩
def integer_k001 : Fin 3 → ℤ := ![-237129662239370065904179978520359438863323353355649024,2721618921872635508664949646231566543802170874377273344,-690500350321599654839122603876292496490511064597266432]
def scale_k001 : ℕ := 1638362853307427120237241005165460942168467932661310527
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
def weight_k011 : RationalVector := ![(4595674595105/1099511627776),(-317220394387/274877906944),(932403536175/274877906944)]
def prior_k011 : RationalVector := weightedRow ![(2272690144327/549755813888),(-97091484177/68719476736),(1841479811179/549755813888)] KAMCoreIIC0.Family.step157.inverse
def increment_k011 : RationalInterval := ⟨(87925252891557/549755813888),(175851043301219/1099511627776)⟩
def integer_k011 : Fin 3 → ℤ := ![-1381509517516466532181841302090108495298455694790361088,-6325996314187440186962153560798373699280559054529232896,-206904799772602980827851025035286718495940649677225984]
def scale_k011 : ℕ := 1638362853307427120237241005165460942168467932661310527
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
def weight_k111 : RationalVector := ![(-1481240099927/274877906944),(1449732484613/549755813888),(2817240449609/1099511627776)]
def prior_k111 : RationalVector := weightedRow ![(-2930059304087/549755813888),(3222340768153/1099511627776),(1621408525383/549755813888)] KAMCoreIIC0.Family.step157.inverse
def increment_k111 : RationalInterval := ⟨(-3385116437123/137438953472),(-3385092196071/137438953472)⟩
def integer_k111 : Fin 3 → ℤ := ![5736236699143857975999905500356967677114119943478575104,2807543706741030970389153982587752665955179884539543552,4894688265331379433192727252303013052248965182737874944]
def scale_k111 : ℕ := 1638362853307427120237241005165460942168467932661310527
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
end ABCFlow.KAMCoreIICubicObservable158

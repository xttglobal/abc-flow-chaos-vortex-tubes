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
namespace ABCFlow.KAMCoreIICubicObservable185
open KAMCoreIIJetStep185 ScaledJetChecker FramedCubicObservable
def weight_k000 : RationalVector := ![(215382048967/1099511627776),(155907894397/274877906944),(-364193428301/1099511627776)]
def prior_k000 : RationalVector := weightedRow ![(106898217395/549755813888),(318365369235/549755813888),(-150014447969/549755813888)] KAMCoreIIC0.Family.step184.inverse
def increment_k000 : RationalInterval := ⟨(-179097447980683/1099511627776),(-89547643323241/549755813888)⟩
def integer_k000 : Fin 3 → ℤ := ![70764988453957834618391564441917271293768222603870208,-67563104450893478044309294517379307545099604002471936,-73337139183351749027120342953266766089714832190341120]
def scale_k000 : ℕ := 230907873941665524628033277041254265213765126313595261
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
def weight_k001 : RationalVector := ![(-995155530023/549755813888),(-2281762363257/549755813888),(2618933212887/1099511627776)]
def prior_k001 : RationalVector := weightedRow ![(-1975658653085/1099511627776),(-2315128171331/549755813888),(2155946571717/1099511627776)] KAMCoreIIC0.Family.step184.inverse
def increment_k001 : RationalInterval := ⟨(160966095609207/549755813888),(157195366225/536870912)⟩
def integer_k001 : Fin 3 → ℤ := ![-477631375148957788571649612751344190644723146227253248,526900709704296590287039846696877296011604945136713728,561316785195047882540205737423023915695400318005346304]
def scale_k001 : ℕ := 230907873941665524628033277041254265213765126313595261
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
def weight_k011 : RationalVector := ![(6792610360583/1099511627776),(12971750429615/1099511627776),(-7317909332683/1099511627776)]
def prior_k011 : RationalVector := weightedRow ![(1685651015225/274877906944),(3270404913919/274877906944),(-6019820941741/1099511627776)] KAMCoreIIC0.Family.step184.inverse
def increment_k011 : RationalInterval := ⟨(-15946215632303/68719476736),(-255136770601781/1099511627776)⟩
def integer_k011 : Fin 3 → ℤ := ![1247482517010993794797238071405272151360502282801840128,-1586766067788593211292504909728227138920242579815596032,-1663117405028323741201175585758056013786277012549206016]
def scale_k011 : ℕ := 230907873941665524628033277041254265213765126313595261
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
def weight_k111 : RationalVector := ![(-1094669198293/137438953472),(-12024812194817/1099511627776),(1627446492145/274877906944)]
def prior_k111 : RationalVector := weightedRow ![(-2173220776679/274877906944),(-11953656313395/1099511627776),(5345353642587/1099511627776)] KAMCoreIIC0.Family.step184.inverse
def increment_k111 : RationalInterval := ⟨(65301118143971/1099511627776),(65301693225557/1099511627776)⟩
def integer_k111 : Fin 3 → ℤ := ![-917596939310485624336639098971638816224718808962367488,1663974635218236348490964660190149902150799798206660608,1688201566174816410525093827969329925592437310824579072]
def scale_k111 : ℕ := 230907873941665524628033277041254265213765126313595261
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
end ABCFlow.KAMCoreIICubicObservable185

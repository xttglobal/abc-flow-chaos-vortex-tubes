/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepZeroData
import ABCFlow.ScaledProjectedPolynomial
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetIntegerEndpoints
open ScaledJetChecker KAMCoreIIJetStepZero

theorem gate (n : ℕ) (A : Fin 3 → ℤ) (S C : Table)
    {r d e : ℕ} (hr : 0 < r) (hd : 0 < d) (T : ScaledInterval) (he : 0 < e)
    (a : RationalVector) (ha : a = fun i => (A i : ℚ)/(r : ℚ))
    (temporal spatial : ℚ) (carry J : RationalInterval) :
    ((((TransportedProjectedChecker.polynomial n a
      (JetChecker.position ScaledProjectedPolynomial.zeroBox (rationalTable d S) (rationalTable d C))
      (T.toRational e)).pad temporal).add carry).pad spatial).Included J ↔
    (ScaledProjectedPolynomial.endpoint
      (ScaledProjectedPolynomial.polynomial n A r S C d T e)
      (ScaledProjectedPolynomial.denominator n r d e) temporal spatial carry).Included
      (ScaledInterval.ofRational J)
      (ScaledProjectedPolynomial.endpointScale
        (ScaledProjectedPolynomial.denominator n r d e) temporal spatial carry)
      (ScaledInterval.rationalScale J) := by
  rw [ha, ← ScaledProjectedPolynomial.polynomial_toRational n A S C hr hd T he]
  exact ScaledProjectedPolynomial.endpoint_included_iff _
    (ScaledProjectedPolynomial.denominator_pos n hr hd he) temporal spatial carry J

def rowScale : Fin 3 → ℕ := ![384654890635870319247397313283588605197553277329098833, 384654890635870319247397313283588605197553277329098833, 384654890635870319247397313283588605197553277329098833]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![383193596988703502141599338442873336624807653287133184, 9408229019325804790494049566891595596856788523155456, 21712751912977539834400114953772470817847482098122752], ![-9128004286073665982290225625343074905935449681821696, 384360800834208655811651603126980610751270699153752064, -5451250263680005639617822730475670552891223957307392], ![-21842211097325514968884126436656560829132862136516608, 4918155388811521659927051549223755400461943924850688, 383347276184980776061131853860132967974872506962018304]]

theorem rowScale_pos (i : Fin 3) : 0 < rowScale i := by
  fin_cases i <;> decide +kernel
theorem row_eq (i : Fin 3) : context.step.inverse i =
    fun j => (rowInteger i j : ℚ)/(rowScale i : ℚ) := by
  funext j
  fin_cases i <;> fin_cases j <;> decide +kernel

theorem h00_included (i : Fin 3) :
    (FramedHigherJetStep.secondCandidate context certificate.second00 input.h00 i).Included (output.h00 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable D (arrayTable h00S)) (rationalTable D (arrayTable h00C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (gate 12 (rowInteger i) (arrayTable h00S) (arrayTable h00C)
    (rowScale_pos i) (by decide : 0 < D) (ScaledInterval.point 1) (by decide : 0 < 16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem h01_included (i : Fin 3) :
    (FramedHigherJetStep.secondCandidate context certificate.second01 input.h01 i).Included (output.h01 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable D (arrayTable h01S)) (rationalTable D (arrayTable h01C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (gate 12 (rowInteger i) (arrayTable h01S) (arrayTable h01C)
    (rowScale_pos i) (by decide : 0 < D) (ScaledInterval.point 1) (by decide : 0 < 16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem h11_included (i : Fin 3) :
    (FramedHigherJetStep.secondCandidate context certificate.second11 input.h11 i).Included (output.h11 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable D (arrayTable h11S)) (rationalTable D (arrayTable h11C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (gate 12 (rowInteger i) (arrayTable h11S) (arrayTable h11C)
    (rowScale_pos i) (by decide : 0 < D) (ScaledInterval.point 1) (by decide : 0 < 16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k000_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third000 input.k000 i).Included (output.k000 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable D (arrayTable k000S)) (rationalTable D (arrayTable k000C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (gate 12 (rowInteger i) (arrayTable k000S) (arrayTable k000C)
    (rowScale_pos i) (by decide : 0 < D) (ScaledInterval.point 1) (by decide : 0 < 16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k001_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third001 input.k001 i).Included (output.k001 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable D (arrayTable k001S)) (rationalTable D (arrayTable k001C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (gate 12 (rowInteger i) (arrayTable k001S) (arrayTable k001C)
    (rowScale_pos i) (by decide : 0 < D) (ScaledInterval.point 1) (by decide : 0 < 16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k011_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third011 input.k011 i).Included (output.k011 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable D (arrayTable k011S)) (rationalTable D (arrayTable k011C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (gate 12 (rowInteger i) (arrayTable k011S) (arrayTable k011C)
    (rowScale_pos i) (by decide : 0 < D) (ScaledInterval.point 1) (by decide : 0 < 16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k111_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third111 input.k111 i).Included (output.k111 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable D (arrayTable k111S)) (rationalTable D (arrayTable k111C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (gate 12 (rowInteger i) (arrayTable k111S) (arrayTable k111C)
    (rowScale_pos i) (by decide : 0 < D) (ScaledInterval.point 1) (by decide : 0 < 16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

end ABCFlow.KAMCoreIIJetIntegerEndpoints










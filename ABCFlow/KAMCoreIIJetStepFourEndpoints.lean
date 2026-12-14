/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetStepFourData
import ABCFlow.KAMCoreIIJetIntegerEndpoints
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStepFour
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![838187187017422192277739575460766754004578145448652749, 838187187017422192277739575460766754004578145448652749, 838187187017422192277739575460766754004578145448652749]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![766077310675253974311755025791022504729526778697089024, 96844587789271440724171386258835129628624885425111040, 214156171886918648877549192335954522467716355594387456], ![-102339635348305093843104570035561435696960200702427136, 825436303420043957947953039330925113407780063153225728, -7186185270023615064764752759754584020925250747236352], ![-215047132918112034160686579076514115333166998908567552, -19886625658988203260943335800068122239279906416492544, 778257473741180879865413280565237699893043760254156800]]

theorem rowScale_pos (i : Fin 3) : 0 < rowScale i := by
  fin_cases i <;> decide +kernel
theorem row_eq (i : Fin 3) : context.step.inverse i =
    fun j => (rowInteger i j : ℚ)/(rowScale i : ℚ) := by
  funext j; fin_cases i <;> fin_cases j <;> decide +kernel

theorem h00_included (i : Fin 3) :
    (FramedHigherJetStep.secondCandidate context certificate.second00 input.h00 i).Included (output.h00 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable h00S)) (rationalTable d (arrayTable h00C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 (rowInteger i) (arrayTable h00S) (arrayTable h00C)
    (rowScale_pos i) (by decide : 0<d) (ScaledInterval.point 1) (by decide : 0<16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem h01_included (i : Fin 3) :
    (FramedHigherJetStep.secondCandidate context certificate.second01 input.h01 i).Included (output.h01 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable h01S)) (rationalTable d (arrayTable h01C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 (rowInteger i) (arrayTable h01S) (arrayTable h01C)
    (rowScale_pos i) (by decide : 0<d) (ScaledInterval.point 1) (by decide : 0<16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem h11_included (i : Fin 3) :
    (FramedHigherJetStep.secondCandidate context certificate.second11 input.h11 i).Included (output.h11 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable h11S)) (rationalTable d (arrayTable h11C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 (rowInteger i) (arrayTable h11S) (arrayTable h11C)
    (rowScale_pos i) (by decide : 0<d) (ScaledInterval.point 1) (by decide : 0<16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k000_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third000 input.k000 i).Included (output.k000 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k000S)) (rationalTable d (arrayTable k000C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 (rowInteger i) (arrayTable k000S) (arrayTable k000C)
    (rowScale_pos i) (by decide : 0<d) (ScaledInterval.point 1) (by decide : 0<16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k001_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third001 input.k001 i).Included (output.k001 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k001S)) (rationalTable d (arrayTable k001C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 (rowInteger i) (arrayTable k001S) (arrayTable k001C)
    (rowScale_pos i) (by decide : 0<d) (ScaledInterval.point 1) (by decide : 0<16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k011_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third011 input.k011 i).Included (output.k011 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k011S)) (rationalTable d (arrayTable k011C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 (rowInteger i) (arrayTable k011S) (arrayTable k011C)
    (rowScale_pos i) (by decide : 0<d) (ScaledInterval.point 1) (by decide : 0<16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

theorem k111_included (i : Fin 3) :
    (FramedHigherJetStep.thirdCandidate context certificate.third111 input.k111 i).Included (output.k111 i) := by
  change ((((TransportedProjectedChecker.polynomial 12 (context.step.inverse i)
    (JetChecker.position ScaledProjectedPolynomial.zeroBox
      (rationalTable d (arrayTable k111S)) (rationalTable d (arrayTable k111C)))
    ((ScaledInterval.point 1).toRational 16)).pad _).add _).pad _).Included _
  apply (KAMCoreIIJetIntegerEndpoints.gate 12 (rowInteger i) (arrayTable k111S) (arrayTable k111C)
    (rowScale_pos i) (by decide : 0<d) (ScaledInterval.point 1) (by decide : 0<16)
    (context.step.inverse i) (row_eq i) _ _ _ _).mpr
  fin_cases i <;> decide +kernel

end ABCFlow.KAMCoreIIJetStepFour

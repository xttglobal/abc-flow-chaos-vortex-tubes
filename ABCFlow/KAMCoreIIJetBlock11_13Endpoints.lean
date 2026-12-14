/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock11_13Data
import ABCFlow.KAMCoreIIJetIntegerEndpoints
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStep11
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![1513887403879595188972327339865955438092668827880560867, 1513887403879595188972327339865955438092668827880560867, 1513887403879595188972327339865955438092668827880560867]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![804727472186181144113648168010515088162061498733035520, 380746632612659852249450226534266367471180489125003264, 652466459644851166455582752293105464289783032701779968], ![-641568685193706286301751314244987257910216123360477184, 1137947644491697648404380242292329492652969518312718336, 127237517442979782127583201194396431802252890615054336], ![-580730640190989302678207473745807186382700826016612352, -435943776380049744821163513004566423359447599843115008, 970646100815406950141645829507912405326899034852425728]]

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

end ABCFlow.KAMCoreIIJetStep11

namespace ABCFlow.KAMCoreIIJetStep12
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![892812475596013840260298918242068454544096512207412057, 892812475596013840260298918242068454544096512207412057, 892812475596013840260298918242068454544096512207412057]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![407330639185198870102835168129322830605385072715497472, 230899662056537843046701922015107938567277989276418048, 380048645307673783767202161612686451849764872602517504], ![-410377557455040151795398984452672026334181162204790784, 607127776056359991831653836287466450319104989680631808, 70974478667156627848875530974883117214230194165907456], ![-332074669571849801304815138236833846893957225409150976, -286409055211958731601005289749507968577331633997217792, 529921482312470557419712989424291430145812567039148032]]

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

end ABCFlow.KAMCoreIIJetStep12

namespace ABCFlow.KAMCoreIIJetStep13
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![2002731629320027453805615823499523881823104128421605981, 2002731629320027453805615823499523881823104128421605981, 667577209773342484601871941166507960607701376140535327]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![822211100251387263960482001594380878178984036692656128, 560007138403176342009375025147660244506601488507731968, 886935021904733639356931210246725463505677659762851840], ![-970511176040577596277077538913080273873284992595918848, 1205402674515341737860270954303952579348830401475903488, 138601990499506176884984194813954282680275522946072576], ![-236872622614787238325437277527129147006982014732599296, -232869709634227506535905094939977630001754401602011136, 366619866553769620803317513079814935781641291103731712]]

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

end ABCFlow.KAMCoreIIJetStep13

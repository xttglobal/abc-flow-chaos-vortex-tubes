/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock8_10Data
import ABCFlow.KAMCoreIIJetIntegerEndpoints
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStep8
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![1060187077475871848226828155719657601556480936670337999, 1060187077475871848226828155719657601556480936670337999, 1060187077475871848226828155719657601556480936670337999]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![777010771773171303352790197030258841579620318507433984, 214985921674250053854063184658546916628022658972254208, 416907775561699090610733001069178843707779671339827200], ![-300136079386521568268420495567214936915394964121190400, 962458925757868648011721224318192016807625621680160768, 63068738447022929490712292712619559476164597754363904], ![-397240230918754433498373511174212256177956586059202560, -178420166816227411680021235613467733482599575791337472, 832360974669416659660573857475349785157201865702637568]]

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

end ABCFlow.KAMCoreIIJetStep8

namespace ABCFlow.KAMCoreIIJetStep9
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![1168709896539480404278166730944266306483529632772058119, 1168709896539480404278166730944266306483529632772058119, 1168709896539480404278166730944266306483529632772058119]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![784718015752543075091562380374679506568121530319896576, 259731836718554167664791368496478197875773283609083904, 483595615934448733983352485747238606870401641634332672], ![-388055232400724946005418792177690885603392274789564416, 1012760046657604481586845874097239888201260059546615808, 85749133226140697679870154562182568830991362586312704], ![-450739462167276525518614698090824637316822726120308736, -245813226358040754669884288999012232502363489417822208, 863425728825382858930499388248371340379204594046074880]]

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

end ABCFlow.KAMCoreIIJetStep9

namespace ABCFlow.KAMCoreIIJetStep10
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![657564923883721608357706220851002473455365311680675539, 657564923883721608357706220851002473455365311680675539, 24354256440137837346581711883370461979828344877062057]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![397131236844292768762780884965069177156673690664960000, 157110121650481400798535312888164345795938012792619008, 280611407332023424820748878199901131539515589512921088], ![-249925702768461547751849267502177470777810983061553152, 535497969247508732996368847069727487590013733592629248, 53886449276328995236666397089497494919182145315405824], ![-9461545032224392053924985201999015540968879309193216, -6107402150919367723348470249352330951627621267406848, 16809757738834070263819853555157995278766007881039872]]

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

end ABCFlow.KAMCoreIIJetStep10

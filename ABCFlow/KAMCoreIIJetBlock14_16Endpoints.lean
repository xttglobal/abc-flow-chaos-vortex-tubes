/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetBlock14_16Data
import ABCFlow.KAMCoreIIJetIntegerEndpoints
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStep14
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![1068761334341808241957195667950059242479618559634222757, 1068761334341808241957195667950059242479618559634222757, 1068761334341808241957195667950059242479618559634222757]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![412694808175900796193690700674339354104883195720761344, 339081567015805416501683869511746889737369220907270144, 517967755766070700029308463345530791513516058037190656], ![-530694148556899844012058729011769530562876546547187712, 556147997833681297617074824345557331768678508784517120, 58758841456456963826753096174618674510421340234711040], ![-356625248529208130135056590151176766004272957430431744, -397840408472262380305893350849672317161923969122566144, 544585516220476555437838758728825076225449737874046976]]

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

end ABCFlow.KAMCoreIIJetStep14

namespace ABCFlow.KAMCoreIIJetStep15
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![2061340569993680494589886870312629230523293961163024085, 2061340569993680494589886870312629230523293961163024085, 2061340569993680494589886870312629230523293961163024085]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![729489593931944662424839418856887534246171846914342912, 726823901141752576520876386600404815272673526188867584, 1073718925504506240512383846959218847389829850617348096], ![-1149667361383664020888177015154533224656043860587184128, 1019742989389114865045191405886277347721178490909753344, 90802906223357701676143233817959371594809435494547456], ![-638686687708586960735779719285044752145905328058269696, -807365134325918332416120753054667682485249410808676352, 980449858931406874138489099977223661084729304292524032]]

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

end ABCFlow.KAMCoreIIJetStep15

namespace ABCFlow.KAMCoreIIJetStep16
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![482890422404974250222693796253399024348963912777625817, 160963474134991416740897932084466341449654637592541939, 482890422404974250222693796253399024348963912777625817]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![152551912354230977123066310697168566093072504060903424, 185549884003559378482284565520955189621865402201014272, 265836697338971386931084277352729643792349637921210368], ![-102724307765783223822565019378394221225739012876009472, 77180234729820245489333043960851166455331165910859776, 5078328187803850667377307278652493662501206537273344], ![-137316927790819424926263369723281991000428387743301632, -196996441398623722769224246715817944277046357139652608, 216300561056121842012415989691153960388420068798627840]]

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

end ABCFlow.KAMCoreIIJetStep16

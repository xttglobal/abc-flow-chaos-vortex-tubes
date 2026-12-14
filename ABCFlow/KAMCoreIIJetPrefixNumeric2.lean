/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIJetPrefixData2
import ABCFlow.KAMCoreIIJetIntegerEndpoints
import ABCFlow.ScaledThirdVariationalChecker
set_option autoImplicit false
set_option maxHeartbeats 2000000
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIIJetStepTwo
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![792116384452384143764971275303251229706527739165683341, 792116384452384143764971275303251229706527739165683341, 792116384452384143764971275303251229706527739165683341]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![766466457568610930495323489395070662724011153749442560, 56159780490184453802961991017427693967339427349921792, 128475241392238029793521298599543801430822457217908736], ![-54597886513995918076890670814925359141099104144195584, 787889935984749238368212545311651739637295773602807808, -18682799597826065472073397771344695365965803096637440], ![-129769890969061131021986609024802084482811232956448768, 9269287390260638137070575768068919574882452175323136, 770138327142006669360537556093044759289033555806519296]]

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

theorem h00_valid : certificate.second00.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position2.sinTable
      KAMCoreIIC0.Family.position2.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.u) (basis.cosTable input.u) h00.sinTable h00.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_lift,h00C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h01_valid : certificate.second01.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position2.sinTable
      KAMCoreIIC0.Family.position2.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.v) (basis.cosTable input.v) h01.sinTable h01.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_lift,h01C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h11_valid : certificate.second11.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position2.sinTable
      KAMCoreIIC0.Family.position2.cosTable (basis.sinTable input.v) (basis.cosTable input.v)
      (basis.sinTable input.v) (basis.cosTable input.v) h11.sinTable h11.cosTable
    rw [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_lift,h11C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k000_valid : certificate.third000.Valid := by
  refine ⟨h00_valid,h00_valid,h00_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position2.sinTable, KAMCoreIIC0.Family.position2.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, k000.sinTable, k000.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_transported,h00C_transported,k000S_lift,k000C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedH00S_eq,← cachedH00C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin2), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos2), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, ScaledFrameJetTables.lift q (arrayTable k000S), ScaledFrameJetTables.lift q (arrayTable k000C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k001_valid : certificate.third001.Valid := by
  refine ⟨h00_valid,h01_valid,h01_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position2.sinTable, KAMCoreIIC0.Family.position2.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, k001.sinTable, k001.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h00S_transported,h00C_transported,h01S_transported,h01C_transported,k001S_lift,k001C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH00S_eq,← cachedH00C_eq,← cachedH01S_eq,← cachedH01C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin2), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos2), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, ScaledFrameJetTables.lift q (arrayTable k001S), ScaledFrameJetTables.lift q (arrayTable k001C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k011_valid : certificate.third011.Valid := by
  refine ⟨h01_valid,h01_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position2.sinTable, KAMCoreIIC0.Family.position2.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k011.sinTable, k011.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_transported,h01C_transported,h11S_transported,h11C_transported,k011S_lift,k011C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH01S_eq,← cachedH01C_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin2), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos2), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k011S), ScaledFrameJetTables.lift q (arrayTable k011C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k111_valid : certificate.third111.Valid := by
  refine ⟨h11_valid,h11_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position2.sinTable, KAMCoreIIC0.Family.position2.cosTable, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k111.sinTable, k111.cosTable⟩
    simp only [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_transported,h11C_transported,k111S_lift,k111C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin2), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos2), arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k111S), ScaledFrameJetTables.lift q (arrayTable k111C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent2_0_valid,tangent2_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStepTwo

namespace ABCFlow.KAMCoreIIJetStepThree
open ScaledJetChecker KAMCoreIIPrecise

def rowScale : Fin 3 → ℕ := ![811845629363161713479466153182922197052236236315049987, 115977947051880244782780879026131742436033748045007141, 811845629363161713479466153182922197052236236315049987]

def rowInteger : Fin 3 → Fin 3 → ℤ := ![![766217516160748017528497564459767816083339474089541632, 75763500004244788110468351383976080336869111113973760, 170941368989959993242890478993509839525607160854609920], ![-10874486491201008311527660251773724075644263866564608, 114907258491986675581574000204511956025720504953339904, -2185275879331965764551717486414434244628018548965376], ![-172389025764549221230478069752211855262653272444370944, -1605731779204317155903150148364545488486599296548864, 773418089345650344731580000765974261021096467935264768]]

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

theorem h00_valid : certificate.second00.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position3.sinTable
      KAMCoreIIC0.Family.position3.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.u) (basis.cosTable input.u) h00.sinTable h00.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_lift,h00C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h01_valid : certificate.second01.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position3.sinTable
      KAMCoreIIC0.Family.position3.cosTable (basis.sinTable input.u) (basis.cosTable input.u)
      (basis.sinTable input.v) (basis.cosTable input.v) h01.sinTable h01.cosTable
    rw [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_lift,h01C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem h11_valid : certificate.second11.Valid := by
  refine ⟨by decide,by intro j; fin_cases j <;> decide,?_,?_⟩
  · change SecondVariationalChecker.Valid 11 KAMCoreIIC0.Family.position3.sinTable
      KAMCoreIIC0.Family.position3.cosTable (basis.sinTable input.v) (basis.cosTable input.v)
      (basis.sinTable input.v) (basis.cosTable input.v) h11.sinTable h11.cosTable
    rw [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_lift,h11C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq]
    exact (ScaledSecondVariationalChecker.valid_iff 11 (d:=D) (by decide) _ _ _ _ _ _ _ _).mpr
      (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k000_valid : certificate.third000.Valid := by
  refine ⟨h00_valid,h00_valid,h00_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position3.sinTable, KAMCoreIIC0.Family.position3.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, k000.sinTable, k000.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,h00S_transported,h00C_transported,k000S_lift,k000C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedH00S_eq,← cachedH00C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin3), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos3), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH00S, arrayTable cachedH00C, ScaledFrameJetTables.lift q (arrayTable k000S), ScaledFrameJetTables.lift q (arrayTable k000C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k001_valid : certificate.third001.Valid := by
  refine ⟨h00_valid,h01_valid,h01_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position3.sinTable, KAMCoreIIC0.Family.position3.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, (h00.on basis input.u input.u).transportedSin input.h00, (h00.on basis input.u input.u).transportedCos input.h00, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, k001.sinTable, k001.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h00S_transported,h00C_transported,h01S_transported,h01C_transported,k001S_lift,k001C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH00S_eq,← cachedH00C_eq,← cachedH01S_eq,← cachedH01C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin3), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos3), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH00S, arrayTable cachedH00C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, ScaledFrameJetTables.lift q (arrayTable k001S), ScaledFrameJetTables.lift q (arrayTable k001C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k011_valid : certificate.third011.Valid := by
  refine ⟨h01_valid,h01_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position3.sinTable, KAMCoreIIC0.Family.position3.cosTable, basis.sinTable input.u, basis.cosTable input.u, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h01.on basis input.u input.v).transportedSin input.h01, (h01.on basis input.u input.v).transportedCos input.h01, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k011.sinTable, k011.cosTable⟩
    simp only [baseS_lift,baseC_lift,uS_eq,uC_eq,vS_eq,vC_eq,h01S_transported,h01C_transported,h11S_transported,h11C_transported,k011S_lift,k011C_lift]
    simp only [← cachedUS_eq,← cachedUC_eq,← cachedVS_eq,← cachedVC_eq,← cachedH01S_eq,← cachedH01C_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin3), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos3), arrayTable cachedUS, arrayTable cachedUC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH01S, arrayTable cachedH01C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k011S), ScaledFrameJetTables.lift q (arrayTable k011C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem k111_valid : certificate.third111.Valid := by
  refine ⟨h11_valid,h11_valid,h11_valid,by decide,by decide,by decide,?_,?_⟩
  · change ThirdVariationalChecker.Valid 11
      ⟨KAMCoreIIC0.Family.position3.sinTable, KAMCoreIIC0.Family.position3.cosTable, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, basis.sinTable input.v, basis.cosTable input.v, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, (h11.on basis input.v input.v).transportedSin input.h11, (h11.on basis input.v input.v).transportedCos input.h11, k111.sinTable, k111.cosTable⟩
    simp only [baseS_lift,baseC_lift,vS_eq,vC_eq,h11S_transported,h11C_transported,k111S_lift,k111C_lift]
    simp only [← cachedVS_eq,← cachedVC_eq,← cachedH11S_eq,← cachedH11C_eq]
    exact (ScaledThirdVariationalChecker.valid_iff 11 (d:=D) (by decide)
      ⟨ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pSin3), ScaledFrameJetTables.lift q (arrayTable KAMCoreIIC0.Family.pCos3), arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedVS, arrayTable cachedVC, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, arrayTable cachedH11S, arrayTable cachedH11C, ScaledFrameJetTables.lift q (arrayTable k111S), ScaledFrameJetTables.lift q (arrayTable k111C)⟩).mpr (by decide +kernel)
  · intro j; fin_cases j <;> constructor <;> decide +kernel

theorem certificate_valid : certificate.Valid := by
  refine ⟨tangent3_0_valid,tangent3_1_valid,h00_valid,h01_valid,h11_valid,
    k000_valid,k001_valid,k011_valid,k111_valid,?_⟩
  intro j
  exact ⟨h00_included j,h01_included j,h11_included j,k000_included j,
    k001_included j,k011_included j,k111_included j⟩
end ABCFlow.KAMCoreIIJetStepThree

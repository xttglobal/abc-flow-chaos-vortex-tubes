/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState8
import ABCFlow.N0ReturnData.Q2TangentState7
import ABCFlow.N0ReturnTrace.Q2Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-366161113973 : ℚ) / 1152921504606846976, (-197622595173 : ℚ) / 1152921504606846976⟩, ⟨(-1857935299517 : ℚ) / 1152921504606846976, (-1722115136449 : ℚ) / 1152921504606846976⟩, ⟨(299234355291 : ℚ) / 288230376151711744, (321093843003 : ℚ) / 288230376151711744⟩], ![⟨(-166730941860409 : ℚ) / 576460752303423488, (-310921256067111 : ℚ) / 1152921504606846976⟩, ⟨(-22332039306807 : ℚ) / 144115188075855872, (-69195528238027 : ℚ) / 576460752303423488⟩, ⟨(-73233773739595 : ℚ) / 576460752303423488, (-119688480686369 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.N0ReturnTrace.Q2.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

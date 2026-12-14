/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState4
import ABCFlow.N0ReturnData.Q0TangentState3
import ABCFlow.N0ReturnTrace.Q0Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-373261806571 : ℚ) / 576460752303423488, (-693850189965 : ℚ) / 1152921504606846976⟩, ⟨(-254095452333 : ℚ) / 144115188075855872, (-1961781840735 : ℚ) / 1152921504606846976⟩, ⟨(163205759551 : ℚ) / 288230376151711744, (432120507813 : ℚ) / 576460752303423488⟩], ![⟨(-188832045568095 : ℚ) / 576460752303423488, (-373557540231965 : ℚ) / 1152921504606846976⟩, ⟨(-10604430146911 : ℚ) / 1152921504606846976, (19024474591093 : ℚ) / 576460752303423488⟩, ⟨(-3450055971929 : ℚ) / 72057594037927936, (-39144540402045 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.N0ReturnTrace.Q0.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

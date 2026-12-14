/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState105
import ABCFlow.N0ReturnData.Q0TangentState104
import ABCFlow.N0ReturnTrace.Q0Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-60175901862743 : ℚ) / 576460752303423488, (-90049674010239 : ℚ) / 1152921504606846976⟩, ⟨(-349513463118469 : ℚ) / 576460752303423488, (-605362253915567 : ℚ) / 1152921504606846976⟩, ⟨(-380130115103415 : ℚ) / 576460752303423488, (-331537036272199 : ℚ) / 576460752303423488⟩], ![⟨(-160055443979729 : ℚ) / 576460752303423488, (-204434856511341 : ℚ) / 1152921504606846976⟩, ⟨(-2524412499971435 : ℚ) / 1152921504606846976, (-544163482496343 : ℚ) / 288230376151711744⟩, ⟨(-2654410898465497 : ℚ) / 1152921504606846976, (-2301404321964215 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.N0ReturnTrace.Q0.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

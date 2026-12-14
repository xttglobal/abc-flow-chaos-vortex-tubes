/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState58
import ABCFlow.N0ReturnData.Q3TangentState57
import ABCFlow.N0ReturnTrace.Q3Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(500604208291985 : ℚ) / 1152921504606846976, (560507703594715 : ℚ) / 1152921504606846976⟩, ⟨(-246205498265085 : ℚ) / 576460752303423488, (-54087346233093 : ℚ) / 144115188075855872⟩, ⟨(384159151632857 : ℚ) / 1152921504606846976, (432078678316371 : ℚ) / 1152921504606846976⟩], ![⟨(1376686824907339 : ℚ) / 576460752303423488, (3095373824799237 : ℚ) / 1152921504606846976⟩, ⟨(-1577879152030961 : ℚ) / 576460752303423488, (-2820031695690501 : ℚ) / 1152921504606846976⟩, ⟨(2066783563854333 : ℚ) / 1152921504606846976, (2388344313796357 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.N0ReturnTrace.Q3.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

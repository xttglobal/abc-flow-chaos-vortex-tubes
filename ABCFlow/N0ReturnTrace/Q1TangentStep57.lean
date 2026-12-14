/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState58
import ABCFlow.N0ReturnData.Q1TangentState57
import ABCFlow.N0ReturnTrace.Q1Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(500693513265505 : ℚ) / 1152921504606846976, (560516079998389 : ℚ) / 1152921504606846976⟩, ⟨(-246263346153275 : ℚ) / 576460752303423488, (-216464514382647 : ℚ) / 576460752303423488⟩, ⟨(192126780756479 : ℚ) / 576460752303423488, (432107499812071 : ℚ) / 1152921504606846976⟩], ![⟨(2740099729724931 : ℚ) / 1152921504606846976, (3079987780194179 : ℚ) / 1152921504606846976⟩, ⟨(-3142186756408065 : ℚ) / 1152921504606846976, (-1404369167288373 : ℚ) / 576460752303423488⟩, ⟨(2057701875075595 : ℚ) / 1152921504606846976, (1188771844625875 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.N0ReturnTrace.Q1.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

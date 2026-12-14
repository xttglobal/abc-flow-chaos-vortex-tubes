/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState58
import ABCFlow.Leg8Data.Q3TangentState57
import ABCFlow.Leg8Trace.Q3Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(66452876285541 : ℚ) / 144115188075855872, (297905587127829 : ℚ) / 576460752303423488⟩, ⟨(-522738979937377 : ℚ) / 1152921504606846976, (-229279194055987 : ℚ) / 576460752303423488⟩, ⟨(203881286756819 : ℚ) / 576460752303423488, (14347279949389 : ℚ) / 36028797018963968⟩], ![⟨(1374164899565199 : ℚ) / 576460752303423488, (3092792615722557 : ℚ) / 1152921504606846976⟩, ⟨(-3153992166656079 : ℚ) / 1152921504606846976, (-1407407473011157 : ℚ) / 576460752303423488⟩, ⟨(2055821551869311 : ℚ) / 1152921504606846976, (2380356437663351 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg8Trace.Q3.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState39
import ABCFlow.Leg8Data.Q3TangentState38
import ABCFlow.Leg8Trace.Q3Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(7420516391947 : ℚ) / 288230376151711744, (34498454138037 : ℚ) / 1152921504606846976⟩, ⟨(-9311328462211 : ℚ) / 576460752303423488, (-15309369078431 : ℚ) / 1152921504606846976⟩, ⟨(20507877570929 : ℚ) / 1152921504606846976, (23681086100353 : ℚ) / 1152921504606846976⟩], ![⟨(125552179034157 : ℚ) / 1152921504606846976, (151070114656731 : ℚ) / 1152921504606846976⟩, ⟨(-50842888137905 : ℚ) / 72057594037927936, (-810026130298013 : ℚ) / 1152921504606846976⟩, ⟨(-615439470031271 : ℚ) / 1152921504606846976, (-582471407831305 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg8Trace.Q3.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState12
import ABCFlow.Leg7Data.Q3TangentState11
import ABCFlow.Leg7Trace.Q3Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(189883961039 : ℚ) / 576460752303423488, (588027182699 : ℚ) / 1152921504606846976⟩, ⟨(-1275749493137 : ℚ) / 1152921504606846976, (-551403686441 : ℚ) / 576460752303423488⟩, ⟨(1402768331173 : ℚ) / 1152921504606846976, (729199004299 : ℚ) / 576460752303423488⟩], ![⟨(-233244642858811 : ℚ) / 1152921504606846976, (-103709760917501 : ℚ) / 576460752303423488⟩, ⟨(-296208586729285 : ℚ) / 1152921504606846976, (-266642896404223 : ℚ) / 1152921504606846976⟩, ⟨(-134623375299975 : ℚ) / 576460752303423488, (-240270137779187 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg7Trace.Q3.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState12
import ABCFlow.Leg2Data.Q3TangentState11
import ABCFlow.Leg2Trace.Q3Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(89355237881 : ℚ) / 288230376151711744, (548511925421 : ℚ) / 1152921504606846976⟩, ⟨(-1146194061307 : ℚ) / 1152921504606846976, (-984776446107 : ℚ) / 1152921504606846976⟩, ⟨(655023394601 : ℚ) / 576460752303423488, (1364401595339 : ℚ) / 1152921504606846976⟩], ![⟨(-235460251880793 : ℚ) / 1152921504606846976, (-209354212484847 : ℚ) / 1152921504606846976⟩, ⟨(-149055696074573 : ℚ) / 576460752303423488, (-134636224382119 : ℚ) / 576460752303423488⟩, ⟨(-129999268459335 : ℚ) / 576460752303423488, (-115601115999317 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg2Trace.Q3.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

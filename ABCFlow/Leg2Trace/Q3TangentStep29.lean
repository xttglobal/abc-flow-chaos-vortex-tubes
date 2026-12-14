/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState30
import ABCFlow.Leg2Data.Q3TangentState29
import ABCFlow.Leg2Trace.Q3Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(7307732971487 : ℚ) / 1152921504606846976, (8358331995773 : ℚ) / 1152921504606846976⟩, ⟨(-2440871208341 : ℚ) / 1152921504606846976, (-1913462918845 : ℚ) / 1152921504606846976⟩, ⟨(1501029851949 : ℚ) / 288230376151711744, (6686215791201 : ℚ) / 1152921504606846976⟩], ![⟨(4371881646573 : ℚ) / 1152921504606846976, (6503749841809 : ℚ) / 576460752303423488⟩, ⟨(-748560778929295 : ℚ) / 1152921504606846976, (-729697223923791 : ℚ) / 1152921504606846976⟩, ⟨(-684190413185195 : ℚ) / 1152921504606846976, (-167624191263585 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg2Trace.Q3.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

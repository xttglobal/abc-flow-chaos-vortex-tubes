/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState110
import ABCFlow.Leg6Data.Q0TangentState109
import ABCFlow.Leg6Trace.Q0Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-231878878635883 : ℚ) / 1152921504606846976, (-197471988036043 : ℚ) / 1152921504606846976⟩, ⟨(97221407192549 : ℚ) / 1152921504606846976, (127706142595353 : ℚ) / 1152921504606846976⟩, ⟨(-198576853477487 : ℚ) / 1152921504606846976, (-175637164310211 : ℚ) / 1152921504606846976⟩], ![⟨(206971737127769 : ℚ) / 288230376151711744, (491614769535117 : ℚ) / 576460752303423488⟩, ⟨(-721283786912319 : ℚ) / 576460752303423488, (-167139012053949 : ℚ) / 144115188075855872⟩, ⟨(-3397389218577 : ℚ) / 288230376151711744, (155049026392245 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg6Trace.Q0.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

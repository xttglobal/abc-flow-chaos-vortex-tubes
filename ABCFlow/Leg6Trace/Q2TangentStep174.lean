/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState175
import ABCFlow.Leg6Data.Q2TangentState174
import ABCFlow.Leg6Trace.Q2Step174

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step174 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step174
  inputBox := box174
  outputBox := box175
  tubeBox := ![![⟨(-60386674034625 : ℚ) / 576460752303423488, (-92001335323807 : ℚ) / 1152921504606846976⟩, ⟨(266072877599345 : ℚ) / 1152921504606846976, (331841337173765 : ℚ) / 1152921504606846976⟩, ⟨(417588419943837 : ℚ) / 1152921504606846976, (462687549650661 : ℚ) / 1152921504606846976⟩], ![⟨(217620573726243 : ℚ) / 576460752303423488, (261721898328681 : ℚ) / 576460752303423488⟩, ⟨(-428654605243139 : ℚ) / 576460752303423488, (-326788735666117 : ℚ) / 576460752303423488⟩, ⟨(-1160593766269275 : ℚ) / 1152921504606846976, (-518583516277915 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step174_accepted : step174.check = true := by
  apply step174.check_of_parts ABCFlow.Leg6Trace.Q2.step174_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

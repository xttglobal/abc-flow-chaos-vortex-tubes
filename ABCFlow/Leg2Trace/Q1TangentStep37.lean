/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState38
import ABCFlow.Leg2Data.Q1TangentState37
import ABCFlow.Leg2Trace.Q1Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(22520636482037 : ℚ) / 1152921504606846976, (13069747766279 : ℚ) / 576460752303423488⟩, ⟨(-13539356991883 : ℚ) / 1152921504606846976, (-11099330100753 : ℚ) / 1152921504606846976⟩, ⟨(15712288503035 : ℚ) / 1152921504606846976, (9035201153109 : ℚ) / 576460752303423488⟩], ![⟨(25984966754551 : ℚ) / 288230376151711744, (62939653305621 : ℚ) / 576460752303423488⟩, ⟨(-802340812009947 : ℚ) / 1152921504606846976, (-798923882485973 : ℚ) / 1152921504606846976⟩, ⟨(-633101599334267 : ℚ) / 1152921504606846976, (-302814935571461 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg2Trace.Q1.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

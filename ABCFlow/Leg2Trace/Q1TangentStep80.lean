/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState81
import ABCFlow.Leg2Data.Q1TangentState80
import ABCFlow.Leg2Trace.Q1Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(57656404331127 : ℚ) / 576460752303423488, (63404335711265 : ℚ) / 576460752303423488⟩, ⟨(-115943623571373 : ℚ) / 576460752303423488, (-215381795774985 : ℚ) / 1152921504606846976⟩, ⟨(-246820598033797 : ℚ) / 1152921504606846976, (-214572034507731 : ℚ) / 1152921504606846976⟩], ![⟨(399520468104677 : ℚ) / 1152921504606846976, (467792022754715 : ℚ) / 1152921504606846976⟩, ⟨(-265098335547031 : ℚ) / 288230376151711744, (-1014436531105693 : ℚ) / 1152921504606846976⟩, ⟨(-374137628933515 : ℚ) / 576460752303423488, (-603734727713953 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg2Trace.Q1.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState42
import ABCFlow.Leg2Data.Q3TangentState41
import ABCFlow.Leg2Trace.Q3Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(5139543783841 : ℚ) / 144115188075855872, (23994482162485 : ℚ) / 576460752303423488⟩, ⟨(-14570490713823 : ℚ) / 576460752303423488, (-24098773481107 : ℚ) / 1152921504606846976⟩, ⟨(28105049004031 : ℚ) / 1152921504606846976, (32846026257385 : ℚ) / 1152921504606846976⟩], ![⟨(53760536919623 : ℚ) / 288230376151711744, (256135867421835 : ℚ) / 1152921504606846976⟩, ⟨(-412729428429145 : ℚ) / 576460752303423488, (-407490767087995 : ℚ) / 576460752303423488⟩, ⟨(-245034789333083 : ℚ) / 576460752303423488, (-437353775263371 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg2Trace.Q3.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

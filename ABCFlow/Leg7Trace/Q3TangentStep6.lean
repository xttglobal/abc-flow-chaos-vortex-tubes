/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState7
import ABCFlow.Leg7Data.Q3TangentState6
import ABCFlow.Leg7Trace.Q3Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-132599510763 : ℚ) / 288230376151711744, (-384474919013 : ℚ) / 1152921504606846976⟩, ⟨(-498762327851 : ℚ) / 288230376151711744, (-1896637512357 : ℚ) / 1152921504606846976⟩, ⟨(1111299555849 : ℚ) / 1152921504606846976, (1230133292245 : ℚ) / 1152921504606846976⟩], ![⟨(-87182474909919 : ℚ) / 288230376151711744, (-82537274353403 : ℚ) / 288230376151711744⟩, ⟨(-1073278705857 : ℚ) / 9007199254740992, (-46891987709565 : ℚ) / 576460752303423488⟩, ⟨(-127890534989771 : ℚ) / 1152921504606846976, (-102728731896737 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg7Trace.Q3.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

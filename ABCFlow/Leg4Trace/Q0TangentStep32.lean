/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState33
import ABCFlow.Leg4Data.Q0TangentState32
import ABCFlow.Leg4Trace.Q0Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(1205113065037 : ℚ) / 144115188075855872, (11092737165651 : ℚ) / 1152921504606846976⟩, ⟨(-4252621428713 : ℚ) / 1152921504606846976, (-3409356819853 : ℚ) / 1152921504606846976⟩, ⟨(229199745071 : ℚ) / 36028797018963968, (8255320508319 : ℚ) / 1152921504606846976⟩], ![⟨(20803414364783 : ℚ) / 1152921504606846976, (15133601333395 : ℚ) / 576460752303423488⟩, ⟨(-775740937074855 : ℚ) / 1152921504606846976, (-382348486917353 : ℚ) / 576460752303423488⟩, ⟨(-87399819562771 : ℚ) / 144115188075855872, (-695445277689939 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg4Trace.Q0.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

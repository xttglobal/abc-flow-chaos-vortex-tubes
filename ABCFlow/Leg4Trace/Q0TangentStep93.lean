/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState94
import ABCFlow.Leg4Data.Q0TangentState93
import ABCFlow.Leg4Trace.Q0Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-127397635685613 : ℚ) / 1152921504606846976, (-92499013382463 : ℚ) / 1152921504606846976⟩, ⟨(-932102483771317 : ℚ) / 1152921504606846976, (-831797815138495 : ℚ) / 1152921504606846976⟩, ⟨(-964022058000311 : ℚ) / 1152921504606846976, (-867105856660643 : ℚ) / 1152921504606846976⟩], ![⟨(-466934922632603 : ℚ) / 1152921504606846976, (-178033227286971 : ℚ) / 576460752303423488⟩, ⟨(-1616341266967597 : ℚ) / 576460752303423488, (-718548913235733 : ℚ) / 288230376151711744⟩, ⟨(-3195591540374929 : ℚ) / 1152921504606846976, (-1419716852431755 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg4Trace.Q0.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

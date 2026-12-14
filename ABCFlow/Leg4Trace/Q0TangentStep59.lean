/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState60
import ABCFlow.Leg4Data.Q0TangentState59
import ABCFlow.Leg4Trace.Q0Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(271655162742151 : ℚ) / 576460752303423488, (603117368284565 : ℚ) / 1152921504606846976⟩, ⟨(-541822590205547 : ℚ) / 1152921504606846976, (-15060806050025 : ℚ) / 36028797018963968⟩, ⟨(213681196721687 : ℚ) / 576460752303423488, (238121424162745 : ℚ) / 576460752303423488⟩], ![⟨(2928823588099831 : ℚ) / 1152921504606846976, (816350690552985 : ℚ) / 288230376151711744⟩, ⟨(-3334866498412145 : ℚ) / 1152921504606846976, (-3002594430687241 : ℚ) / 1152921504606846976⟩, ⟨(1154568134153197 : ℚ) / 576460752303423488, (1315115533377947 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg4Trace.Q0.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState123
import ABCFlow.Leg2Data.Q3TangentState122
import ABCFlow.Leg2Trace.Q3Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(35578650517849 : ℚ) / 144115188075855872, (338076347561521 : ℚ) / 1152921504606846976⟩, ⟨(74429332381571 : ℚ) / 576460752303423488, (25953184969327 : ℚ) / 144115188075855872⟩, ⟨(-208992240672187 : ℚ) / 576460752303423488, (-11449617099619 : ℚ) / 36028797018963968⟩], ![⟨(1343875528442273 : ℚ) / 1152921504606846976, (805917770154641 : ℚ) / 576460752303423488⟩, ⟨(803130651711743 : ℚ) / 1152921504606846976, (545615784511137 : ℚ) / 576460752303423488⟩, ⟨(-1959656034204453 : ℚ) / 1152921504606846976, (-1680860055576353 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg2Trace.Q3.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

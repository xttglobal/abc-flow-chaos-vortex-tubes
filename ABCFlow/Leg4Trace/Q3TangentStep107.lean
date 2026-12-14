/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState108
import ABCFlow.Leg4Data.Q3TangentState107
import ABCFlow.Leg4Trace.Q3Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-2710238898639 : ℚ) / 36028797018963968, (-57948003116617 : ℚ) / 1152921504606846976⟩, ⟨(-628278320517215 : ℚ) / 1152921504606846976, (-540552817807203 : ℚ) / 1152921504606846976⟩, ⟨(-687268400247927 : ℚ) / 1152921504606846976, (-298377367599561 : ℚ) / 576460752303423488⟩], ![⟨(-102609131300081 : ℚ) / 576460752303423488, (-99271892151603 : ℚ) / 1152921504606846976⟩, ⟨(-2208274704383213 : ℚ) / 1152921504606846976, (-1886890170957079 : ℚ) / 1152921504606846976⟩, ⟨(-586743309227637 : ℚ) / 288230376151711744, (-1011615146642757 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg4Trace.Q3.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

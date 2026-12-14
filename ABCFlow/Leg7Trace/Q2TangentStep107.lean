/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState108
import ABCFlow.Leg7Data.Q2TangentState107
import ABCFlow.Leg7Trace.Q2Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-79816097610405 : ℚ) / 1152921504606846976, (-48294800138771 : ℚ) / 1152921504606846976⟩, ⟨(-630291526675119 : ℚ) / 1152921504606846976, (-16880826883349 : ℚ) / 36028797018963968⟩, ⟨(-173267654569215 : ℚ) / 288230376151711744, (-149888060634091 : ℚ) / 288230376151711744⟩], ![⟨(-77694547854921 : ℚ) / 576460752303423488, (-37820245274757 : ℚ) / 1152921504606846976⟩, ⟨(-2269652719355135 : ℚ) / 1152921504606846976, (-966623842477689 : ℚ) / 576460752303423488⟩, ⟨(-2407288602636475 : ℚ) / 1152921504606846976, (-258638734433201 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg7Trace.Q2.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState95
import ABCFlow.Leg7Data.Q2TangentState94
import ABCFlow.Leg7Trace.Q2Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-218102011394909 : ℚ) / 1152921504606846976, (-22126561756883 : ℚ) / 144115188075855872⟩, ⟨(-1231792978186265 : ℚ) / 1152921504606846976, (-1118699591969889 : ℚ) / 1152921504606846976⟩, ⟨(-633996732724475 : ℚ) / 576460752303423488, (-36153537263101 : ℚ) / 36028797018963968⟩], ![⟨(-196721135732285 : ℚ) / 288230376151711744, (-653057979531865 : ℚ) / 1152921504606846976⟩, ⟨(-4408491622405151 : ℚ) / 1152921504606846976, (-1994062193995267 : ℚ) / 576460752303423488⟩, ⟨(-4362630394218077 : ℚ) / 1152921504606846976, (-3938794403908319 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg7Trace.Q2.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState34
import ABCFlow.Leg7Data.Q2TangentState33
import ABCFlow.Leg7Trace.Q2Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(13208878713071 : ℚ) / 1152921504606846976, (3798399831485 : ℚ) / 288230376151711744⟩, ⟨(-749982755827 : ℚ) / 144115188075855872, (-2420073120439 : ℚ) / 576460752303423488⟩, ⟨(9848662134415 : ℚ) / 1152921504606846976, (2773696690785 : ℚ) / 288230376151711744⟩], ![⟨(39460599974297 : ℚ) / 1152921504606846976, (25675265595839 : ℚ) / 576460752303423488⟩, ⟨(-857044127547583 : ℚ) / 1152921504606846976, (-421506550596633 : ℚ) / 576460752303423488⟩, ⟨(-380103239827059 : ℚ) / 576460752303423488, (-756529551846995 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg7Trace.Q2.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

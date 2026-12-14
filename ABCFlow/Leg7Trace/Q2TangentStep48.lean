/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState49
import ABCFlow.Leg7Data.Q2TangentState48
import ABCFlow.Leg7Trace.Q2Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(126049489218435 : ℚ) / 1152921504606846976, (36951275473953 : ℚ) / 288230376151711744⟩, ⟨(-106291784390635 : ℚ) / 1152921504606846976, (-88467501746525 : ℚ) / 1152921504606846976⟩, ⟨(44305371819765 : ℚ) / 576460752303423488, (104934957461653 : ℚ) / 1152921504606846976⟩], ![⟨(645491773512735 : ℚ) / 1152921504606846976, (191040068332411 : ℚ) / 288230376151711744⟩, ⟨(-1147816885797353 : ℚ) / 1152921504606846976, (-268156712061761 : ℚ) / 288230376151711744⟩, ⟨(-28657992624521 : ℚ) / 576460752303423488, (68872350460081 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg7Trace.Q2.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

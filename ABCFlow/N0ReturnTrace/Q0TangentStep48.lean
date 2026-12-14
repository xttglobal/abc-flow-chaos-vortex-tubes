/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState49
import ABCFlow.N0ReturnData.Q0TangentState48
import ABCFlow.N0ReturnTrace.Q0Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(132515090452299 : ℚ) / 1152921504606846976, (155378523655083 : ℚ) / 1152921504606846976⟩, ⟨(-114482312727153 : ℚ) / 1152921504606846976, (-47677363680295 : ℚ) / 576460752303423488⟩, ⟨(47231082361061 : ℚ) / 576460752303423488, (111845360403797 : ℚ) / 1152921504606846976⟩], ![⟨(348128577189425 : ℚ) / 576460752303423488, (411781078677385 : ℚ) / 576460752303423488⟩, ⟨(-1131145363660641 : ℚ) / 1152921504606846976, (-1043615009438061 : ℚ) / 1152921504606846976⟩, ⟨(72290178169959 : ℚ) / 1152921504606846976, (102159457506611 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.N0ReturnTrace.Q0.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

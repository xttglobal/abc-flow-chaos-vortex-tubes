/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState10
import ABCFlow.N0ReturnData.Q0TangentState9
import ABCFlow.N0ReturnTrace.Q0Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-15103234407 : ℚ) / 1152921504606846976, (45878120537 : ℚ) / 288230376151711744⟩, ⟨(-784773199259 : ℚ) / 576460752303423488, (-1396933935389 : ℚ) / 1152921504606846976⟩, ⟨(658390732843 : ℚ) / 576460752303423488, (682090396169 : ℚ) / 576460752303423488⟩], ![⟨(-143385740716703 : ℚ) / 576460752303423488, (-260473565230255 : ℚ) / 1152921504606846976⟩, ⟨(-242427912059735 : ℚ) / 1152921504606846976, (-104485454586071 : ℚ) / 576460752303423488⟩, ⟨(-202733722400417 : ℚ) / 1152921504606846976, (-86969371998299 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.N0ReturnTrace.Q0.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

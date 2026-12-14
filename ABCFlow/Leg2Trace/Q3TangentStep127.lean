/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState128
import ABCFlow.Leg2Data.Q3TangentState127
import ABCFlow.Leg2Trace.Q3Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(279124073379425 : ℚ) / 576460752303423488, (571886981626025 : ℚ) / 1152921504606846976⟩, ⟨(54014421927739 : ℚ) / 144115188075855872, (443978973210269 : ℚ) / 1152921504606846976⟩, ⟨(-641835363206367 : ℚ) / 1152921504606846976, (-627383881830315 : ℚ) / 1152921504606846976⟩], ![⟨(82156271690991 : ℚ) / 36028797018963968, (2723440078464969 : ℚ) / 1152921504606846976⟩, ⟨(1067627564121161 : ℚ) / 576460752303423488, (2215796889932531 : ℚ) / 1152921504606846976⟩, ⟨(-3071703683174091 : ℚ) / 1152921504606846976, (-742492517771765 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg2Trace.Q3.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

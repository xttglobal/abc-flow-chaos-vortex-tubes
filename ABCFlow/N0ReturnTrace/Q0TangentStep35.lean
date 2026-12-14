/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState36
import ABCFlow.N0ReturnData.Q0TangentState35
import ABCFlow.N0ReturnTrace.Q0Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(9037928183073 : ℚ) / 576460752303423488, (5227726348999 : ℚ) / 288230376151711744⟩, ⟨(-2441406867421 : ℚ) / 288230376151711744, (-7948173353549 : ℚ) / 1152921504606846976⟩, ⟨(12956418632435 : ℚ) / 1152921504606846976, (14766661396563 : ℚ) / 1152921504606846976⟩], ![⟨(69189753412685 : ℚ) / 1152921504606846976, (85613768612095 : ℚ) / 1152921504606846976⟩, ⟨(-797889737896619 : ℚ) / 1152921504606846976, (-395993844327965 : ℚ) / 576460752303423488⟩, ⟨(-335358767171073 : ℚ) / 576460752303423488, (-81745850773511 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.N0ReturnTrace.Q0.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

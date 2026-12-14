/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState99
import ABCFlow.Leg6Data.Q1TangentState98
import ABCFlow.Leg6Trace.Q1Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-43586018821211 : ℚ) / 1152921504606846976, (-4723059282715 : ℚ) / 144115188075855872⟩, ⟨(-11165969031345 : ℚ) / 288230376151711744, (-19723509117583 : ℚ) / 576460752303423488⟩, ⟨(-88896988227949 : ℚ) / 1152921504606846976, (-43106017251165 : ℚ) / 576460752303423488⟩], ![⟨(67380220264739 : ℚ) / 576460752303423488, (80503121699683 : ℚ) / 576460752303423488⟩, ⟨(-1080834210434359 : ℚ) / 1152921504606846976, (-1075910061577689 : ℚ) / 1152921504606846976⟩, ⟨(-222229332947031 : ℚ) / 288230376151711744, (-854225513966537 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg6Trace.Q1.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

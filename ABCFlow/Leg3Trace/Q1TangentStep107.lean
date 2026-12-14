/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState108
import ABCFlow.Leg3Data.Q1TangentState107
import ABCFlow.Leg3Trace.Q1Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-41867678794119 : ℚ) / 1152921504606846976, (-2430875293035 : ℚ) / 144115188075855872⟩, ⟨(-108278068253637 : ℚ) / 288230376151711744, (-370662676318683 : ℚ) / 1152921504606846976⟩, ⟨(-482100694980931 : ℚ) / 1152921504606846976, (-418286722317659 : ℚ) / 1152921504606846976⟩], ![⟨(-3602628315283 : ℚ) / 72057594037927936, (35926618570093 : ℚ) / 1152921504606846976⟩, ⟨(-1775026934768793 : ℚ) / 1152921504606846976, (-754786808121193 : ℚ) / 576460752303423488⟩, ⟨(-1914856206654835 : ℚ) / 1152921504606846976, (-1654750364043241 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg3Trace.Q1.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

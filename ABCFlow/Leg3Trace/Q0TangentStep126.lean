/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState127
import ABCFlow.Leg3Data.Q0TangentState126
import ABCFlow.Leg3Trace.Q0Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(480469327166871 : ℚ) / 1152921504606846976, (541382183659667 : ℚ) / 1152921504606846976⟩, ⟨(90656618881489 : ℚ) / 288230376151711744, (13139172713091 : ℚ) / 36028797018963968⟩, ⟨(-608179616448523 : ℚ) / 1152921504606846976, (-548307717070037 : ℚ) / 1152921504606846976⟩], ![⟨(36706866925007 : ℚ) / 18014398509481984, (334851957919621 : ℚ) / 144115188075855872⟩, ⟨(935863158815559 : ℚ) / 576460752303423488, (1090236739597813 : ℚ) / 576460752303423488⟩, ⟨(-3024180159514675 : ℚ) / 1152921504606846976, (-1343715182369521 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg3Trace.Q0.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState20
import ABCFlow.Leg4Data.Q1TangentState19
import ABCFlow.Leg4Trace.Q1Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(224183165867 : ℚ) / 144115188075855872, (2040070537501 : ℚ) / 1152921504606846976⟩, ⟨(-74461179319 : ℚ) / 288230376151711744, (-131330928257 : ℚ) / 576460752303423488⟩, ⟨(1974222864431 : ℚ) / 1152921504606846976, (2164056813825 : ℚ) / 1152921504606846976⟩], ![⟨(-21692598473255 : ℚ) / 288230376151711744, (-74041528318933 : ℚ) / 1152921504606846976⟩, ⟨(-513487479451547 : ℚ) / 1152921504606846976, (-242890324268455 : ℚ) / 576460752303423488⟩, ⟨(-481382315475863 : ℚ) / 1152921504606846976, (-454002249822443 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg4Trace.Q1.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

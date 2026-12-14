/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState113
import ABCFlow.Leg4Data.Q3TangentState112
import ABCFlow.Leg4Trace.Q3Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(90718870801 : ℚ) / 4503599627370496, (43063566452203 : ℚ) / 1152921504606846976⟩, ⟨(-160343365684867 : ℚ) / 576460752303423488, (-269217407726717 : ℚ) / 1152921504606846976⟩, ⟨(-196505026557069 : ℚ) / 576460752303423488, (-174494650669173 : ℚ) / 576460752303423488⟩], ![⟨(5528095318363 : ℚ) / 36028797018963968, (248648098719077 : ℚ) / 1152921504606846976⟩, ⟨(-1120701600126589 : ℚ) / 1152921504606846976, (-925660909350895 : ℚ) / 1152921504606846976⟩, ⟨(-170858274882329 : ℚ) / 144115188075855872, (-302927896054497 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg4Trace.Q3.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

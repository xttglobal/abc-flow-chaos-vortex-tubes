/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState166
import ABCFlow.Leg6Data.Q3TangentState165
import ABCFlow.Leg6Trace.Q3Step165

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step165 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step165
  inputBox := box165
  outputBox := box166
  tubeBox := ![![⟨(69079160491155 : ℚ) / 576460752303423488, (187532386820683 : ℚ) / 1152921504606846976⟩, ⟨(480691546323969 : ℚ) / 576460752303423488, (558869104700435 : ℚ) / 576460752303423488⟩, ⟨(1045404496980129 : ℚ) / 1152921504606846976, (604844564487877 : ℚ) / 576460752303423488⟩], ![⟨(-252157745366423 : ℚ) / 1152921504606846976, (-107230688839701 : ℚ) / 1152921504606846976⟩, ⟨(-1437553517445371 : ℚ) / 576460752303423488, (-1222874728564467 : ℚ) / 576460752303423488⟩, ⟨(-721118921939669 : ℚ) / 288230376151711744, (-2444331638109151 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step165_accepted : step165.check = true := by
  apply step165.check_of_parts ABCFlow.Leg6Trace.Q3.step165_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

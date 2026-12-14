/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState110
import ABCFlow.Leg6Data.Q3TangentState109
import ABCFlow.Leg6Trace.Q3Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-231008310892543 : ℚ) / 1152921504606846976, (-196726651720133 : ℚ) / 1152921504606846976⟩, ⟨(24101032519137 : ℚ) / 288230376151711744, (63386619103861 : ℚ) / 576460752303423488⟩, ⟨(-12379653748267 : ℚ) / 72057594037927936, (-43811061921667 : ℚ) / 288230376151711744⟩], ![⟨(207329885381317 : ℚ) / 288230376151711744, (984937700812069 : ℚ) / 1152921504606846976⟩, ⟨(-723236067163549 : ℚ) / 576460752303423488, (-1341001457357183 : ℚ) / 1152921504606846976⟩, ⟨(-16419188796849 : ℚ) / 1152921504606846976, (19064914025183 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg6Trace.Q3.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

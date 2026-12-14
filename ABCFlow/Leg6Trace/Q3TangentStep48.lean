/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState49
import ABCFlow.Leg6Data.Q3TangentState48
import ABCFlow.Leg6Trace.Q3Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(1238381375165 : ℚ) / 576460752303423488, (2576981765241 : ℚ) / 576460752303423488⟩, ⟨(-28074671714411 : ℚ) / 1152921504606846976, (-26121750271345 : ℚ) / 1152921504606846976⟩, ⟨(18015551126435 : ℚ) / 1152921504606846976, (20370942904521 : ℚ) / 1152921504606846976⟩], ![⟨(121438560558531 : ℚ) / 1152921504606846976, (71289094694523 : ℚ) / 576460752303423488⟩, ⟨(-26280507335211 : ℚ) / 288230376151711744, (-29219356844681 : ℚ) / 576460752303423488⟩, ⟨(242604529415581 : ℚ) / 576460752303423488, (123264761371881 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg6Trace.Q3.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

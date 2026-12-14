/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState94
import ABCFlow.Leg6Data.Q3TangentState93
import ABCFlow.Leg6Trace.Q3Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-22777118038191 : ℚ) / 1152921504606846976, (-10191973512913 : ℚ) / 576460752303423488⟩, ⟨(-58623868112727 : ℚ) / 1152921504606846976, (-3561111025709 : ℚ) / 72057594037927936⟩, ⟨(-19420575863343 : ℚ) / 288230376151711744, (-37645087891781 : ℚ) / 576460752303423488⟩], ![⟨(25333495096877 : ℚ) / 576460752303423488, (64505601963225 : ℚ) / 1152921504606846976⟩, ⟨(-132745833842041 : ℚ) / 144115188075855872, (-1046517472834513 : ℚ) / 1152921504606846976⟩, ⟨(-952592012925719 : ℚ) / 1152921504606846976, (-942547848099009 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg6Trace.Q3.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

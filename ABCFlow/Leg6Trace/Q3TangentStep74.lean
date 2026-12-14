/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState75
import ABCFlow.Leg6Data.Q3TangentState74
import ABCFlow.Leg6Trace.Q3Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(-3719440441779 : ℚ) / 72057594037927936, (-50104655303447 : ℚ) / 1152921504606846976⟩, ⟨(-87252680249551 : ℚ) / 1152921504606846976, (-78830573464667 : ℚ) / 1152921504606846976⟩, ⟨(6381142633059 : ℚ) / 576460752303423488, (24474255452095 : ℚ) / 1152921504606846976⟩], ![⟨(-249396911615961 : ℚ) / 576460752303423488, (-410127163924639 : ℚ) / 1152921504606846976⟩, ⟨(-500144817957265 : ℚ) / 576460752303423488, (-464686026547659 : ℚ) / 576460752303423488⟩, ⟨(662576229133 : ℚ) / 576460752303423488, (64644481896081 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg6Trace.Q3.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

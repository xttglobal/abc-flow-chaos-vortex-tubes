/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState162
import ABCFlow.Leg6Data.Q0TangentState161
import ABCFlow.Leg6Trace.Q0Step161

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step161 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step161
  inputBox := box161
  outputBox := box162
  tubeBox := ![![⟨(77211232446719 : ℚ) / 288230376151711744, (352534709922903 : ℚ) / 1152921504606846976⟩, ⟨(766394269480529 : ℚ) / 576460752303423488, (1702505389862139 : ℚ) / 1152921504606846976⟩, ⟨(1639314061618881 : ℚ) / 1152921504606846976, (1809523620710543 : ℚ) / 1152921504606846976⟩], ![⟨(-712828404295531 : ℚ) / 1152921504606846976, (-566663622190889 : ℚ) / 1152921504606846976⟩, ⟨(-2141958234751685 : ℚ) / 576460752303423488, (-3809366852643673 : ℚ) / 1152921504606846976⟩, ⟨(-4293385857095821 : ℚ) / 1152921504606846976, (-955391577372677 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step161_accepted : step161.check = true := by
  apply step161.check_of_parts ABCFlow.Leg6Trace.Q0.step161_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

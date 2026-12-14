/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState64
import ABCFlow.Leg6Data.Q2TangentState63
import ABCFlow.Leg6Trace.Q2Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(-121603501780879 : ℚ) / 1152921504606846976, (-109855561586225 : ℚ) / 1152921504606846976⟩, ⟨(-76431775512443 : ℚ) / 576460752303423488, (-141384654901349 : ℚ) / 1152921504606846976⟩, ⟨(54941524701879 : ℚ) / 576460752303423488, (58888647963221 : ℚ) / 576460752303423488⟩], ![⟨(-530900398124039 : ℚ) / 576460752303423488, (-59141223314573 : ℚ) / 72057594037927936⟩, ⟨(-381551686545065 : ℚ) / 288230376151711744, (-1402758682275885 : ℚ) / 1152921504606846976⟩, ⟨(1129732995233757 : ℚ) / 1152921504606846976, (74503827314221 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg6Trace.Q2.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

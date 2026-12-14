/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState17
import ABCFlow.Leg6Data.Q1TangentState16
import ABCFlow.Leg6Trace.Q1Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(-9029753623953 : ℚ) / 576460752303423488, (-8881733392239 : ℚ) / 576460752303423488⟩, ⟨(-20703289598689 : ℚ) / 1152921504606846976, (-9698117310387 : ℚ) / 576460752303423488⟩, ⟨(-856440725377 : ℚ) / 1152921504606846976, (-27114898257 : ℚ) / 144115188075855872⟩], ![⟨(-65406531686365 : ℚ) / 576460752303423488, (-114779528379323 : ℚ) / 1152921504606846976⟩, ⟨(248818355228533 : ℚ) / 1152921504606846976, (140395936973877 : ℚ) / 576460752303423488⟩, ⟨(83319950535727 : ℚ) / 288230376151711744, (94751469328173 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg6Trace.Q1.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState138
import ABCFlow.Leg6Data.Q0TangentState137
import ABCFlow.Leg6Trace.Q0Step137

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step137 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step137
  inputBox := box137
  outputBox := box138
  tubeBox := ![![⟨(-297249015091131 : ℚ) / 1152921504606846976, (-268916808161013 : ℚ) / 1152921504606846976⟩, ⟨(324143778657755 : ℚ) / 1152921504606846976, (334009872648757 : ℚ) / 1152921504606846976⟩, ⟨(95890921206891 : ℚ) / 576460752303423488, (247754823489147 : ℚ) / 1152921504606846976⟩], ![⟨(682695589830119 : ℚ) / 1152921504606846976, (415785063642021 : ℚ) / 576460752303423488⟩, ⟨(-1348983130488727 : ℚ) / 1152921504606846976, (-308637604832049 : ℚ) / 288230376151711744⟩, ⟨(-75657190310503 : ℚ) / 576460752303423488, (13096618997827 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step137_accepted : step137.check = true := by
  apply step137.check_of_parts ABCFlow.Leg6Trace.Q0.step137_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

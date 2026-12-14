/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState80
import ABCFlow.Leg6Data.Q0TangentState79
import ABCFlow.Leg6Trace.Q0Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(-28415829175801 : ℚ) / 1152921504606846976, (-24096909580309 : ℚ) / 1152921504606846976⟩, ⟨(-63426827902541 : ℚ) / 1152921504606846976, (-60773084662995 : ℚ) / 1152921504606846976⟩, ⟨(-26465681219989 : ℚ) / 1152921504606846976, (-9699007343785 : ℚ) / 576460752303423488⟩], ![⟨(-201018835703021 : ℚ) / 1152921504606846976, (-39536411542473 : ℚ) / 288230376151711744⟩, ⟨(-834041366728535 : ℚ) / 1152921504606846976, (-822248162377251 : ℚ) / 1152921504606846976⟩, ⟨(-220828929211825 : ℚ) / 576460752303423488, (-360897272484131 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg6Trace.Q0.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

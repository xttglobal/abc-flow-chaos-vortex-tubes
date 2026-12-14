/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState165
import ABCFlow.Leg6Data.Q0TangentState164
import ABCFlow.Leg6Trace.Q0Step164

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step164 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step164
  inputBox := box164
  outputBox := box165
  tubeBox := ![![⟨(89511095664013 : ℚ) / 576460752303423488, (229016580103701 : ℚ) / 1152921504606846976⟩, ⟨(1086079739094139 : ℚ) / 1152921504606846976, (1253040759565777 : ℚ) / 1152921504606846976⟩, ⟨(1177297597092075 : ℚ) / 1152921504606846976, (1350959004962291 : ℚ) / 1152921504606846976⟩], ![⟨(-180117915165917 : ℚ) / 576460752303423488, (-210212805101083 : ℚ) / 1152921504606846976⟩, ⟨(-3185251970132185 : ℚ) / 1152921504606846976, (-1365166744659293 : ℚ) / 576460752303423488⟩, ⟨(-3197703328314349 : ℚ) / 1152921504606846976, (-2733327654253245 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step164_accepted : step164.check = true := by
  apply step164.check_of_parts ABCFlow.Leg6Trace.Q0.step164_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

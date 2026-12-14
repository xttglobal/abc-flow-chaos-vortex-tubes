/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState152
import ABCFlow.Leg6Data.Q2TangentState151
import ABCFlow.Leg6Trace.Q2Step151

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step151 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step151
  inputBox := box151
  outputBox := box152
  tubeBox := ![![⟨(25332885873901 : ℚ) / 288230376151711744, (39741269439391 : ℚ) / 288230376151711744⟩, ⟨(1207528215184517 : ℚ) / 1152921504606846976, (1370264226133651 : ℚ) / 1152921504606846976⟩, ⟨(320639865881991 : ℚ) / 288230376151711744, (719179127234715 : ℚ) / 576460752303423488⟩], ![⟨(-513962458484465 : ℚ) / 1152921504606846976, (-385391277533671 : ℚ) / 1152921504606846976⟩, ⟨(-3516287601276355 : ℚ) / 1152921504606846976, (-3072860022193603 : ℚ) / 1152921504606846976⟩, ⟨(-3337639050144427 : ℚ) / 1152921504606846976, (-1446869846349431 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step151_accepted : step151.check = true := by
  apply step151.check_of_parts ABCFlow.Leg6Trace.Q2.step151_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

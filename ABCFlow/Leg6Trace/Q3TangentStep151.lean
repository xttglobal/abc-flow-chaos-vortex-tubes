/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState152
import ABCFlow.Leg6Data.Q3TangentState151
import ABCFlow.Leg6Trace.Q3Step151

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step151 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step151
  inputBox := box151
  outputBox := box152
  tubeBox := ![![⟨(100841091991353 : ℚ) / 1152921504606846976, (158479337732079 : ℚ) / 1152921504606846976⟩, ⟨(75406913327217 : ℚ) / 72057594037927936, (684620537477199 : ℚ) / 576460752303423488⟩, ⟨(640830977276707 : ℚ) / 576460752303423488, (1437441373366833 : ℚ) / 1152921504606846976⟩], ![⟨(-514164355117517 : ℚ) / 1152921504606846976, (-24074882495627 : ℚ) / 72057594037927936⟩, ⟨(-3522896753652985 : ℚ) / 1152921504606846976, (-3078372600433319 : ℚ) / 1152921504606846976⟩, ⟨(-1672160154572683 : ℚ) / 576460752303423488, (-2899360052896587 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step151_accepted : step151.check = true := by
  apply step151.check_of_parts ABCFlow.Leg6Trace.Q3.step151_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

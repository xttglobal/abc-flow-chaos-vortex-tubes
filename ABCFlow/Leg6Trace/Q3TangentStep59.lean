/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState60
import ABCFlow.Leg6Data.Q3TangentState59
import ABCFlow.Leg6Trace.Q3Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(-18789216131423 : ℚ) / 288230376151711744, (-31480370413497 : ℚ) / 576460752303423488⟩, ⟨(-106839479788109 : ℚ) / 1152921504606846976, (-94168913138755 : ℚ) / 1152921504606846976⟩, ⟨(9456981738935 : ℚ) / 144115188075855872, (85456928616275 : ℚ) / 1152921504606846976⟩], ![⟨(-613573956447967 : ℚ) / 1152921504606846976, (-495035574993059 : ℚ) / 1152921504606846976⟩, ⟨(-519797323180297 : ℚ) / 576460752303423488, (-28272336698157 : ℚ) / 36028797018963968⟩, ⟨(858669671904983 : ℚ) / 1152921504606846976, (470508323925063 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg6Trace.Q3.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

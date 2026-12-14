/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState66
import ABCFlow.Leg6Data.Q0TangentState65
import ABCFlow.Leg6Trace.Q0Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(-129632408634597 : ℚ) / 1152921504606846976, (-61796644454439 : ℚ) / 576460752303423488⟩, ⟨(-19835724372637 : ℚ) / 144115188075855872, (-153631446601767 : ℚ) / 1152921504606846976⟩, ⟨(28745357486485 : ℚ) / 288230376151711744, (58817054745707 : ℚ) / 576460752303423488⟩], ![⟨(-1140336176993431 : ℚ) / 1152921504606846976, (-269628524114955 : ℚ) / 288230376151711744⟩, ⟨(-1600201678945447 : ℚ) / 1152921504606846976, (-1538898966837567 : ℚ) / 1152921504606846976⟩, ⟨(1125789769314291 : ℚ) / 1152921504606846976, (1170468712600797 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg6Trace.Q0.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

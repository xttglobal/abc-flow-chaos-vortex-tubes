/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState174
import ABCFlow.Leg6Data.Q0TangentState173
import ABCFlow.Leg6Trace.Q0Step173

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step173 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step173
  inputBox := box173
  outputBox := box174
  tubeBox := ![![⟨(-97819886154625 : ℚ) / 1152921504606846976, (-17284201879731 : ℚ) / 288230376151711744⟩, ⟨(158798993127417 : ℚ) / 576460752303423488, (386918623815429 : ℚ) / 1152921504606846976⟩, ⟨(110592625148507 : ℚ) / 288230376151711744, (248315316588707 : ℚ) / 576460752303423488⟩], ![⟨(379883573691373 : ℚ) / 1152921504606846976, (231478532779673 : ℚ) / 576460752303423488⟩, ⟨(-1002518048434753 : ℚ) / 1152921504606846976, (-793638811900283 : ℚ) / 1152921504606846976⟩, ⟨(-304872303136621 : ℚ) / 288230376151711744, (-1073800175364697 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step173_accepted : step173.check = true := by
  apply step173.check_of_parts ABCFlow.Leg6Trace.Q0.step173_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

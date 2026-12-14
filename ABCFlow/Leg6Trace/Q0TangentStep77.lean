/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState78
import ABCFlow.Leg6Data.Q0TangentState77
import ABCFlow.Leg6Trace.Q0Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(-37898378009285 : ℚ) / 1152921504606846976, (-15887628850001 : ℚ) / 576460752303423488⟩, ⟨(-34832325894313 : ℚ) / 576460752303423488, (-65054157169523 : ℚ) / 1152921504606846976⟩, ⟨(-6595386241319 : ℚ) / 576460752303423488, (-4527109301335 : ℚ) / 1152921504606846976⟩], ![⟨(-73314538196065 : ℚ) / 288230376151711744, (-234613565534695 : ℚ) / 1152921504606846976⟩, ⟨(-433016426978055 : ℚ) / 576460752303423488, (-834059752054853 : ℚ) / 1152921504606846976⟩, ⟨(-289171901323371 : ℚ) / 1152921504606846976, (-96126482703981 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg6Trace.Q0.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

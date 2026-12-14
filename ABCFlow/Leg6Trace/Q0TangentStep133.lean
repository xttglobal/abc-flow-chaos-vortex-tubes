/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState134
import ABCFlow.Leg6Data.Q0TangentState133
import ABCFlow.Leg6Trace.Q0Step133

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step133 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step133
  inputBox := box133
  outputBox := box134
  tubeBox := ![![⟨(-434179749247355 : ℚ) / 1152921504606846976, (-381444704178393 : ℚ) / 1152921504606846976⟩, ⟨(46288476876409 : ℚ) / 144115188075855872, (415165668357933 : ℚ) / 1152921504606846976⟩, ⟨(-23166173064559 : ℚ) / 576460752303423488, (13101137064665 : ℚ) / 576460752303423488⟩], ![⟨(1252118912251971 : ℚ) / 1152921504606846976, (1524057762246943 : ℚ) / 1152921504606846976⟩, ⟨(-1949598733685369 : ℚ) / 1152921504606846976, (-420541524625639 : ℚ) / 288230376151711744⟩, ⟨(321283351424319 : ℚ) / 576460752303423488, (932798240778567 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step133_accepted : step133.check = true := by
  apply step133.check_of_parts ABCFlow.Leg6Trace.Q0.step133_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

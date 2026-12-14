/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState91
import ABCFlow.Leg6Data.Q0TangentState90
import ABCFlow.Leg6Trace.Q0Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-8538177822247 : ℚ) / 576460752303423488, (-7952117105695 : ℚ) / 576460752303423488⟩, ⟨(-60479826626363 : ℚ) / 1152921504606846976, (-3755417568215 : ℚ) / 72057594037927936⟩, ⟨(-35313451928515 : ℚ) / 576460752303423488, (-33847098505583 : ℚ) / 576460752303423488⟩], ![⟨(15844765028959 : ℚ) / 1152921504606846976, (27520940757437 : ℚ) / 1152921504606846976⟩, ⟨(-1018200135464899 : ℚ) / 1152921504606846976, (-996661153761053 : ℚ) / 1152921504606846976⟩, ⟨(-462410116982415 : ℚ) / 576460752303423488, (-898334698226951 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg6Trace.Q0.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

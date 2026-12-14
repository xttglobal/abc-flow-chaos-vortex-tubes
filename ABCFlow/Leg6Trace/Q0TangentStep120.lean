/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState121
import ABCFlow.Leg6Data.Q0TangentState120
import ABCFlow.Leg6Trace.Q0Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(-974817897349131 : ℚ) / 1152921504606846976, (-891205815450419 : ℚ) / 1152921504606846976⟩, ⟨(762430752246347 : ℚ) / 1152921504606846976, (212440661422237 : ℚ) / 288230376151711744⟩, ⟨(-741947135903031 : ℚ) / 1152921504606846976, (-340017551360471 : ℚ) / 576460752303423488⟩], ![⟨(489893888587363 : ℚ) / 144115188075855872, (4308394319855447 : ℚ) / 1152921504606846976⟩, ⟨(-4509814759502931 : ℚ) / 1152921504606846976, (-256885140852533 : ℚ) / 72057594037927936⟩, ⟨(3084351554589437 : ℚ) / 1152921504606846976, (3464440493231705 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg6Trace.Q0.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

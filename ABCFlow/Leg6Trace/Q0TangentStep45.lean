/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState46
import ABCFlow.Leg6Data.Q0TangentState45
import ABCFlow.Leg6Trace.Q0Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(590484288125 : ℚ) / 72057594037927936, (696996549065 : ℚ) / 72057594037927936⟩, ⟨(-5928010456517 : ℚ) / 288230376151711744, (-23145786649903 : ℚ) / 1152921504606846976⟩, ⟨(12201665324333 : ℚ) / 1152921504606846976, (14001166467039 : ℚ) / 1152921504606846976⟩], ![⟨(169664260839045 : ℚ) / 1152921504606846976, (44012683370549 : ℚ) / 288230376151711744⟩, ⟨(31358240300251 : ℚ) / 1152921504606846976, (80646300706347 : ℚ) / 1152921504606846976⟩, ⟨(508494864006089 : ℚ) / 1152921504606846976, (532667783409895 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg6Trace.Q0.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

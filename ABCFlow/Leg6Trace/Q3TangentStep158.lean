/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState159
import ABCFlow.Leg6Data.Q3TangentState158
import ABCFlow.Leg6Trace.Q3Step158

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step158 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step158
  inputBox := box158
  outputBox := box159
  tubeBox := ![![⟨(97176435873907 : ℚ) / 288230376151711744, (406102445027193 : ℚ) / 1152921504606846976⟩, ⟨(1909812666706259 : ℚ) / 1152921504606846976, (988383257548825 : ℚ) / 576460752303423488⟩, ⟨(250706011265457 : ℚ) / 144115188075855872, (128919784279369 : ℚ) / 72057594037927936⟩], ![⟨(-927003250927605 : ℚ) / 1152921504606846976, (-859488719173721 : ℚ) / 1152921504606846976⟩, ⟨(-4992496240073527 : ℚ) / 1152921504606846976, (-4756122559050247 : ℚ) / 1152921504606846976⟩, ⟨(-1232326168104721 : ℚ) / 288230376151711744, (-2360855629210807 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step158_accepted : step158.check = true := by
  apply step158.check_of_parts ABCFlow.Leg6Trace.Q3.step158_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

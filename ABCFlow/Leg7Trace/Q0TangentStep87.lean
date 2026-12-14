/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState88
import ABCFlow.Leg7Data.Q0TangentState87
import ABCFlow.Leg7Trace.Q0Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(3909397114399 : ℚ) / 144115188075855872, (14238275740549 : ℚ) / 288230376151711744⟩, ⟨(-549358347444589 : ℚ) / 1152921504606846976, (-241041574632549 : ℚ) / 576460752303423488⟩, ⟨(-607072711231283 : ℚ) / 1152921504606846976, (-540212640890171 : ℚ) / 1152921504606846976⟩], ![⟨(19355455146639 : ℚ) / 1152921504606846976, (27837947532111 : ℚ) / 288230376151711744⟩, ⟨(-1014221120763709 : ℚ) / 576460752303423488, (-111935719891503 : ℚ) / 72057594037927936⟩, ⟨(-1972619037741947 : ℚ) / 1152921504606846976, (-1717923057227523 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg7Trace.Q0.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState3
import ABCFlow.Leg6Trace.Q3TangentStep1
import ABCFlow.Leg6Trace.Q3Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-12470582848743 : ℚ) / 1152921504606846976, (-12345869106469 : ℚ) / 1152921504606846976⟩, ⟨(-4132656087715 : ℚ) / 1152921504606846976, (-2701620416097 : ℚ) / 1152921504606846976⟩, ⟨(288358274049 : ℚ) / 576460752303423488, (867585493621 : ℚ) / 1152921504606846976⟩], ![⟨(-1304604987181 : ℚ) / 288230376151711744, (-2435533126647 : ℚ) / 1152921504606846976⟩, ⟨(52118636391553 : ℚ) / 576460752303423488, (26256581742771 : ℚ) / 288230376151711744⟩, ⟨(25982594986195 : ℚ) / 1152921504606846976, (39215410182027 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg6Trace.Q3.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

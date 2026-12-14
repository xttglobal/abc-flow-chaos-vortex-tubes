/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState121
import ABCFlow.Leg6Data.Q1TangentState120
import ABCFlow.Leg6Trace.Q1Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(-974604858360283 : ℚ) / 1152921504606846976, (-890843148073439 : ℚ) / 1152921504606846976⟩, ⟨(761936285977691 : ℚ) / 1152921504606846976, (849386631587783 : ℚ) / 1152921504606846976⟩, ⟨(-11590813093795 : ℚ) / 18014398509481984, (-679777979948473 : ℚ) / 1152921504606846976⟩], ![⟨(3924946804640371 : ℚ) / 1152921504606846976, (4315606287252019 : ℚ) / 1152921504606846976⟩, ⟨(-2258210039348601 : ℚ) / 576460752303423488, (-514434633635429 : ℚ) / 144115188075855872⟩, ⟨(771999527840791 : ℚ) / 288230376151711744, (3469295598981699 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg6Trace.Q1.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

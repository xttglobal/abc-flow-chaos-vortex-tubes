/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState82
import ABCFlow.Leg6Data.Q0TangentState81
import ABCFlow.Leg6Trace.Q0Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(-21938035436513 : ℚ) / 1152921504606846976, (-19033655434265 : ℚ) / 1152921504606846976⟩, ⟨(-30137811962453 : ℚ) / 576460752303423488, (-29515860254007 : ℚ) / 576460752303423488⟩, ⟨(-18762619332083 : ℚ) / 576460752303423488, (-3958701827921 : ℚ) / 144115188075855872⟩], ![⟨(-16740331426097 : ℚ) / 144115188075855872, (-102807980755641 : ℚ) / 1152921504606846976⟩, ⟨(-841305124592983 : ℚ) / 1152921504606846976, (-207554377064185 : ℚ) / 288230376151711744⟩, ⟨(-570859731419683 : ℚ) / 1152921504606846976, (-502789344846359 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg6Trace.Q0.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

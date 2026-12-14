/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState92
import ABCFlow.Leg2Data.Q0TangentState91
import ABCFlow.Leg2Trace.Q0Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-14823001179927 : ℚ) / 144115188075855872, (-84969006778729 : ℚ) / 1152921504606846976⟩, ⟨(-421567574286073 : ℚ) / 576460752303423488, (-751742074477253 : ℚ) / 1152921504606846976⟩, ⟨(-218768666207841 : ℚ) / 288230376151711744, (-786864899318163 : ℚ) / 1152921504606846976⟩], ![⟨(-491076125277811 : ℚ) / 1152921504606846976, (-186714843086607 : ℚ) / 576460752303423488⟩, ⟨(-3273535069201291 : ℚ) / 1152921504606846976, (-2914192031357307 : ℚ) / 1152921504606846976⟩, ⟨(-3226087687970939 : ℚ) / 1152921504606846976, (-2868559649553031 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg2Trace.Q0.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

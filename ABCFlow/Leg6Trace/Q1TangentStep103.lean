/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState104
import ABCFlow.Leg6Data.Q1TangentState103
import ABCFlow.Leg6Trace.Q1Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-91161551692865 : ℚ) / 1152921504606846976, (-39022346415461 : ℚ) / 576460752303423488⟩, ⟨(-8511455406197 : ℚ) / 1152921504606846976, (3227388209197 : ℚ) / 1152921504606846976⟩, ⟨(-111834813652789 : ℚ) / 1152921504606846976, (-52528822594661 : ℚ) / 576460752303423488⟩], ![⟨(309042685189939 : ℚ) / 1152921504606846976, (45904557822455 : ℚ) / 144115188075855872⟩, ⟨(-277950280542893 : ℚ) / 288230376151711744, (-273620566695453 : ℚ) / 288230376151711744⟩, ⟨(-647077855146227 : ℚ) / 1152921504606846976, (-142199499310029 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg6Trace.Q1.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

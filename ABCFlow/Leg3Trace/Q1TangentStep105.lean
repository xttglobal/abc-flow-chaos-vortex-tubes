/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState106
import ABCFlow.Leg3Data.Q1TangentState105
import ABCFlow.Leg3Trace.Q1Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-86212887700173 : ℚ) / 1152921504606846976, (-15096965574297 : ℚ) / 288230376151711744⟩, ⟨(-559775329168957 : ℚ) / 1152921504606846976, (-482654719213911 : ℚ) / 1152921504606846976⟩, ⟨(-305934455655295 : ℚ) / 576460752303423488, (-265805498884501 : ℚ) / 576460752303423488⟩], ![⟨(-119264704390763 : ℚ) / 576460752303423488, (-32090694250809 : ℚ) / 288230376151711744⟩, ⟨(-1145405287265101 : ℚ) / 576460752303423488, (-1965934166277643 : ℚ) / 1152921504606846976⟩, ⟨(-1210765191072457 : ℚ) / 576460752303423488, (-2092151065148841 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg3Trace.Q1.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

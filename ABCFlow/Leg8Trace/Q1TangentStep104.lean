/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState105
import ABCFlow.Leg8Data.Q1TangentState104
import ABCFlow.Leg8Trace.Q1Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-132650394168609 : ℚ) / 1152921504606846976, (-24970915481621 : ℚ) / 288230376151711744⟩, ⟨(-380994210341981 : ℚ) / 576460752303423488, (-330079627009271 : ℚ) / 576460752303423488⟩, ⟨(-207011653948507 : ℚ) / 288230376151711744, (-722472416259943 : ℚ) / 1152921504606846976⟩], ![⟨(-168482363980885 : ℚ) / 576460752303423488, (-218404461648079 : ℚ) / 1152921504606846976⟩, ⟨(-2600067787259693 : ℚ) / 1152921504606846976, (-2242596075654725 : ℚ) / 1152921504606846976⟩, ⟨(-42684371964509 : ℚ) / 18014398509481984, (-2368928382290469 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg8Trace.Q1.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

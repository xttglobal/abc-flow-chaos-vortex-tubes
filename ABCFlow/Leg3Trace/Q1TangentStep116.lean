/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState117
import ABCFlow.Leg3Data.Q1TangentState116
import ABCFlow.Leg3Trace.Q1Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(103900266487345 : ℚ) / 1152921504606846976, (124952621388147 : ℚ) / 1152921504606846976⟩, ⟨(-86540504584397 : ℚ) / 1152921504606846976, (-26022477511239 : ℚ) / 576460752303423488⟩, ⟨(-61640827173119 : ℚ) / 288230376151711744, (-120604705404955 : ℚ) / 576460752303423488⟩], ![⟨(543130526914159 : ℚ) / 1152921504606846976, (647762761054287 : ℚ) / 1152921504606846976⟩, ⟨(-292984374803869 : ℚ) / 1152921504606846976, (-62723026736511 : ℚ) / 576460752303423488⟩, ⟨(-1101678492705227 : ℚ) / 1152921504606846976, (-1048140947992021 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg3Trace.Q1.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

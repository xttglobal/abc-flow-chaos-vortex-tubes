/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState74
import ABCFlow.Leg3Data.Q3TangentState73
import ABCFlow.Leg3Trace.Q3Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(200842470434689 : ℚ) / 1152921504606846976, (114132751822501 : ℚ) / 576460752303423488⟩, ⟨(-57364442279957 : ℚ) / 288230376151711744, (-205995268374845 : ℚ) / 1152921504606846976⟩, ⟨(-10573454918939 : ℚ) / 576460752303423488, (17889054151939 : ℚ) / 1152921504606846976⟩], ![⟨(15693387718351 : ℚ) / 18014398509481984, (298601636339585 : ℚ) / 288230376151711744⟩, ⟨(-365771413388763 : ℚ) / 288230376151711744, (-1278385554500419 : ℚ) / 1152921504606846976⟩, ⟨(79836411439719 : ℚ) / 288230376151711744, (543991160567201 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg3Trace.Q3.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

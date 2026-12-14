/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState51
import ABCFlow.Leg6Data.Q3TangentState50
import ABCFlow.Leg6Trace.Q3Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(-2110381494387 : ℚ) / 576460752303423488, (-613571829433 : ℚ) / 1152921504606846976⟩, ⟨(-33784749194691 : ℚ) / 1152921504606846976, (-30598063626241 : ℚ) / 1152921504606846976⟩, ⟨(23043212724519 : ℚ) / 1152921504606846976, (26135831328467 : ℚ) / 1152921504606846976⟩], ![⟨(63327616645991 : ℚ) / 1152921504606846976, (95644065209497 : ℚ) / 1152921504606846976⟩, ⟨(-206104355772755 : ℚ) / 1152921504606846976, (-153428145134255 : ℚ) / 1152921504606846976⟩, ⟨(245656642010799 : ℚ) / 576460752303423488, (501013882425801 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg6Trace.Q3.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

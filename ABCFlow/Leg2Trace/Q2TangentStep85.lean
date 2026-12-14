/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState86
import ABCFlow.Leg2Data.Q2TangentState85
import ABCFlow.Leg2Trace.Q2Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(22549690652843 : ℚ) / 576460752303423488, (7946744438853 : ℚ) / 144115188075855872⟩, ⟨(-399276212242967 : ℚ) / 1152921504606846976, (-87941522233175 : ℚ) / 288230376151711744⟩, ⟨(-447766174929619 : ℚ) / 1152921504606846976, (-199348442664769 : ℚ) / 576460752303423488⟩], ![⟨(95402394116623 : ℚ) / 1152921504606846976, (85330858905523 : ℚ) / 576460752303423488⟩, ⟨(-1637034755684811 : ℚ) / 1152921504606846976, (-1456662406320991 : ℚ) / 1152921504606846976⟩, ⟨(-1578391512840623 : ℚ) / 1152921504606846976, (-686564853056033 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg2Trace.Q2.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

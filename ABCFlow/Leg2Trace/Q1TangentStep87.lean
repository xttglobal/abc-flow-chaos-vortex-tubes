/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState88
import ABCFlow.Leg2Data.Q1TangentState87
import ABCFlow.Leg2Trace.Q1Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(507867708477 : ℚ) / 576460752303423488, (25063341804075 : ℚ) / 1152921504606846976⟩, ⟨(-517301656289779 : ℚ) / 1152921504606846976, (-113330762274143 : ℚ) / 288230376151711744⟩, ⟨(-140794042179707 : ℚ) / 288230376151711744, (-501388070529337 : ℚ) / 1152921504606846976⟩], ![⟨(-70375666655433 : ℚ) / 1152921504606846976, (20039831725821 : ℚ) / 1152921504606846976⟩, ⟨(-1032718218401971 : ℚ) / 576460752303423488, (-113656009436435 : ℚ) / 72057594037927936⟩, ⟨(-1013306476330413 : ℚ) / 576460752303423488, (-1772846672339763 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg2Trace.Q1.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

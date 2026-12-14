/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState67
import ABCFlow.Leg2Data.Q0TangentState66
import ABCFlow.Leg2Trace.Q0Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(469025393097819 : ℚ) / 1152921504606846976, (522914713215635 : ℚ) / 1152921504606846976⟩, ⟨(-125493145436557 : ℚ) / 288230376151711744, (-112937513557717 : ℚ) / 288230376151711744⟩, ⟨(150201264083737 : ℚ) / 576460752303423488, (179057721476927 : ℚ) / 576460752303423488⟩], ![⟨(82269372146009 : ℚ) / 36028797018963968, (2981268412890605 : ℚ) / 1152921504606846976⟩, ⟨(-3236777958934679 : ℚ) / 1152921504606846976, (-723792899957551 : ℚ) / 288230376151711744⟩, ⟨(2099390431760103 : ℚ) / 1152921504606846976, (2426579025088115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg2Trace.Q0.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState63
import ABCFlow.Leg2Data.Q2TangentState62
import ABCFlow.Leg2Trace.Q2Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(635192658939305 : ℚ) / 1152921504606846976, (646616330585121 : ℚ) / 1152921504606846976⟩, ⟨(-607864621380117 : ℚ) / 1152921504606846976, (-2307054298713 : ℚ) / 4503599627370496⟩, ⟨(239490820696979 : ℚ) / 576460752303423488, (123522507167349 : ℚ) / 288230376151711744⟩], ![⟨(3716936496709293 : ℚ) / 1152921504606846976, (951977432155207 : ℚ) / 288230376151711744⟩, ⟨(-3980775451425383 : ℚ) / 1152921504606846976, (-971292084680351 : ℚ) / 288230376151711744⟩, ⟨(1527908168934445 : ℚ) / 576460752303423488, (1567817402909685 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg2Trace.Q2.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState82
import ABCFlow.Leg2Data.Q2TangentState81
import ABCFlow.Leg2Trace.Q2Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(104282415796711 : ℚ) / 1152921504606846976, (58080052490893 : ℚ) / 576460752303423488⟩, ⟨(-253119163521007 : ℚ) / 1152921504606846976, (-231482267066239 : ℚ) / 1152921504606846976⟩, ⟨(-280362020790797 : ℚ) / 1152921504606846976, (-246308154977705 : ℚ) / 1152921504606846976⟩], ![⟨(86631240589795 : ℚ) / 288230376151711744, (25666680128777 : ℚ) / 72057594037927936⟩, ⟨(-563502336740717 : ℚ) / 576460752303423488, (-528653755497203 : ℚ) / 576460752303423488⟩, ⟨(-111891534117949 : ℚ) / 144115188075855872, (-744832680690511 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg2Trace.Q2.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

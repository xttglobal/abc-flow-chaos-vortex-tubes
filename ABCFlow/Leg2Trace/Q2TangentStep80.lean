/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState81
import ABCFlow.Leg2Data.Q2TangentState80
import ABCFlow.Leg2Trace.Q2Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(14438446743105 : ℚ) / 144115188075855872, (15877392239723 : ℚ) / 144115188075855872⟩, ⟨(-231940150401825 : ℚ) / 1152921504606846976, (-107730988773563 : ℚ) / 576460752303423488⟩, ⟨(-246754487497517 : ℚ) / 1152921504606846976, (-107243610333799 : ℚ) / 576460752303423488⟩], ![⟨(201056003284877 : ℚ) / 576460752303423488, (235342282383361 : ℚ) / 576460752303423488⟩, ⟨(-1039527052611 : ℚ) / 1125899906842624, (-254602086846847 : ℚ) / 288230376151711744⟩, ⟨(-751525971224039 : ℚ) / 1152921504606846976, (-606381812308787 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg2Trace.Q2.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState62
import ABCFlow.Leg3Data.Q3TangentState61
import ABCFlow.Leg3Trace.Q3Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(296204527121611 : ℚ) / 576460752303423488, (621181017690265 : ℚ) / 1152921504606846976⟩, ⟨(-144380047348095 : ℚ) / 288230376151711744, (-543702115654163 : ℚ) / 1152921504606846976⟩, ⟨(57001653213349 : ℚ) / 144115188075855872, (59658596004699 : ℚ) / 144115188075855872⟩], ![⟨(3686545660868273 : ℚ) / 1152921504606846976, (967813790304745 : ℚ) / 288230376151711744⟩, ⟨(-1004394039624253 : ℚ) / 288230376151711744, (-1902708522794537 : ℚ) / 576460752303423488⟩, ⟨(187133865805767 : ℚ) / 72057594037927936, (397938768432357 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg3Trace.Q3.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

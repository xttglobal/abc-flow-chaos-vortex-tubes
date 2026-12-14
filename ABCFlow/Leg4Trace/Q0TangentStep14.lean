/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState15
import ABCFlow.Leg4Data.Q0TangentState14
import ABCFlow.Leg4Trace.Q0Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(817051009635 : ℚ) / 1152921504606846976, (991693329591 : ℚ) / 1152921504606846976⟩, ⟨(-636237693377 : ℚ) / 1152921504606846976, (-130484781063 : ℚ) / 288230376151711744⟩, ⟨(1326519969425 : ℚ) / 1152921504606846976, (1419173781059 : ℚ) / 1152921504606846976⟩], ![⟨(-83408734728121 : ℚ) / 576460752303423488, (-72679639819729 : ℚ) / 576460752303423488⟩, ⟨(-377104582807885 : ℚ) / 1152921504606846976, (-43801310343533 : ℚ) / 144115188075855872⟩, ⟨(-344725690790479 : ℚ) / 1152921504606846976, (-316748333745761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg4Trace.Q0.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

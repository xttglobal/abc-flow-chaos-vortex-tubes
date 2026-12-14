/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState47
import ABCFlow.Leg4Data.Q2TangentState46
import ABCFlow.Leg4Trace.Q2Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(4927127794633 : ℚ) / 72057594037927936, (92457726783097 : ℚ) / 1152921504606846976⟩, ⟨(-8084738160807 : ℚ) / 144115188075855872, (-13438912512883 : ℚ) / 288230376151711744⟩, ⟨(6933880404905 : ℚ) / 144115188075855872, (65665101037419 : ℚ) / 1152921504606846976⟩], ![⟨(200847141836891 : ℚ) / 576460752303423488, (238427525514407 : ℚ) / 576460752303423488⟩, ⟨(-888035398182705 : ℚ) / 1152921504606846976, (-849773991268533 : ℚ) / 1152921504606846976⟩, ⟨(-108424180594981 : ℚ) / 576460752303423488, (-129333370210845 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg4Trace.Q2.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

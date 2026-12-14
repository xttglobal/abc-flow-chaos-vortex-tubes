/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState36
import ABCFlow.Leg2Data.Q3TangentState35
import ABCFlow.Leg2Trace.Q3Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(16802152902567 : ℚ) / 1152921504606846976, (1214798818567 : ℚ) / 72057594037927936⟩, ⟨(-9070442938723 : ℚ) / 1152921504606846976, (-7382307049995 : ℚ) / 1152921504606846976⟩, ⟨(752752776035 : ℚ) / 72057594037927936, (13725991416681 : ℚ) / 1152921504606846976⟩], ![⟨(34833251278955 : ℚ) / 576460752303423488, (21538578825995 : ℚ) / 288230376151711744⟩, ⟨(-799413706286997 : ℚ) / 1152921504606846976, (-793419449592439 : ℚ) / 1152921504606846976⟩, ⟨(-335848225979731 : ℚ) / 576460752303423488, (-654965450512829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg2Trace.Q3.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

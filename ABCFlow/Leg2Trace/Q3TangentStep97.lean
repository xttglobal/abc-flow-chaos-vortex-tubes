/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState98
import ABCFlow.Leg2Data.Q3TangentState97
import ABCFlow.Leg2Trace.Q3Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-239527257673427 : ℚ) / 1152921504606846976, (-228266419136983 : ℚ) / 1152921504606846976⟩, ⟨(-281696059411201 : ℚ) / 288230376151711744, (-551346989131859 : ℚ) / 576460752303423488⟩, ⟨(-1174626846855625 : ℚ) / 1152921504606846976, (-576002944453089 : ℚ) / 576460752303423488⟩], ![⟨(-869103715443877 : ℚ) / 1152921504606846976, (-418278610826931 : ℚ) / 576460752303423488⟩, ⟨(-1096942150268117 : ℚ) / 288230376151711744, (-4270426707628143 : ℚ) / 1152921504606846976⟩, ⟨(-4444826836777983 : ℚ) / 1152921504606846976, (-1082319448062603 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg2Trace.Q3.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState93
import ABCFlow.Leg4Data.Q2TangentState92
import ABCFlow.Leg4Trace.Q2Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-46648741795935 : ℚ) / 576460752303423488, (-59677478233537 : ℚ) / 1152921504606846976⟩, ⟨(-834405488534247 : ℚ) / 1152921504606846976, (-368942327581323 : ℚ) / 576460752303423488⟩, ⟨(-217382130481527 : ℚ) / 288230376151711744, (-777480558185955 : ℚ) / 1152921504606846976⟩], ![⟨(-91132826523123 : ℚ) / 288230376151711744, (-127911770157663 : ℚ) / 576460752303423488⟩, ⟨(-1466884985422717 : ℚ) / 576460752303423488, (-646875231959767 : ℚ) / 288230376151711744⟩, ⟨(-1449872830426311 : ℚ) / 576460752303423488, (-1279324124175013 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg4Trace.Q2.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState51
import ABCFlow.Leg8Data.Q3TangentState50
import ABCFlow.Leg8Trace.Q3Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(192005433714865 : ℚ) / 1152921504606846976, (224862153044461 : ℚ) / 1152921504606846976⟩, ⟨(-172730129003957 : ℚ) / 1152921504606846976, (-144293323988927 : ℚ) / 1152921504606846976⟩, ⟨(69667674686919 : ℚ) / 576460752303423488, (82396247885403 : ℚ) / 576460752303423488⟩], ![⟨(967227958813599 : ℚ) / 1152921504606846976, (142647746013759 : ℚ) / 144115188075855872⟩, ⟨(-343815640532629 : ℚ) / 288230376151711744, (-1241035479412045 : ℚ) / 1152921504606846976⟩, ⟨(171337420718937 : ℚ) / 576460752303423488, (515367047496561 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg8Trace.Q3.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

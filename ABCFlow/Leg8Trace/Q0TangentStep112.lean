/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState113
import ABCFlow.Leg8Data.Q0TangentState112
import ABCFlow.Leg8Trace.Q0Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(53179131813041 : ℚ) / 1152921504606846976, (36355920743191 : ℚ) / 576460752303423488⟩, ⟨(-128339349832937 : ℚ) / 576460752303423488, (-210753614479917 : ℚ) / 1152921504606846976⟩, ⟨(-174295480299075 : ℚ) / 576460752303423488, (-315998362387215 : ℚ) / 1152921504606846976⟩], ![⟨(145849301949813 : ℚ) / 576460752303423488, (362550607633391 : ℚ) / 1152921504606846976⟩, ⟨(-856340726175835 : ℚ) / 1152921504606846976, (-342135722476311 : ℚ) / 576460752303423488⟩, ⟨(-148991410332457 : ℚ) / 144115188075855872, (-271379057929135 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg8Trace.Q0.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

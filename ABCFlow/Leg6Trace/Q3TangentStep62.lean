/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState63
import ABCFlow.Leg6Data.Q3TangentState62
import ABCFlow.Leg6Trace.Q3Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(-112076166178421 : ℚ) / 1152921504606846976, (-49620564149095 : ℚ) / 576460752303423488⟩, ⟨(-35991720822813 : ℚ) / 288230376151711744, (-32765974620273 : ℚ) / 288230376151711744⟩, ⟨(25757092658837 : ℚ) / 288230376151711744, (56232706715865 : ℚ) / 576460752303423488⟩], ![⟨(-970322255860525 : ℚ) / 1152921504606846976, (-211178956661301 : ℚ) / 288230376151711744⟩, ⟨(-715586617074835 : ℚ) / 576460752303423488, (-646938203984337 : ℚ) / 576460752303423488⟩, ⟨(1080318389239107 : ℚ) / 1152921504606846976, (1158385957482667 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg6Trace.Q3.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

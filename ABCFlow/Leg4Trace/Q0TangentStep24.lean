/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState25
import ABCFlow.Leg4Data.Q0TangentState24
import ABCFlow.Leg4Trace.Q0Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(3365134477777 : ℚ) / 1152921504606846976, (3817557867305 : ℚ) / 1152921504606846976⟩, ⟨(-37843447947 : ℚ) / 72057594037927936, (-117693734215 : ℚ) / 288230376151711744⟩, ⟨(3169081629051 : ℚ) / 1152921504606846976, (1748409393881 : ℚ) / 576460752303423488⟩], ![⟨(-9703021411011 : ℚ) / 288230376151711744, (-30772887968053 : ℚ) / 1152921504606846976⟩, ⟨(-645525585198011 : ℚ) / 1152921504606846976, (-77430952316939 : ℚ) / 144115188075855872⟩, ⟨(-607189830738771 : ℚ) / 1152921504606846976, (-145656446232695 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg4Trace.Q0.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

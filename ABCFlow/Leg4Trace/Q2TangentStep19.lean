/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState20
import ABCFlow.Leg4Data.Q2TangentState19
import ABCFlow.Leg4Trace.Q2Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(28019419867 : ℚ) / 18014398509481984, (254973725497 : ℚ) / 144115188075855872⟩, ⟨(-148968588499 : ℚ) / 576460752303423488, (-131368738465 : ℚ) / 576460752303423488⟩, ⟨(493472020009 : ℚ) / 288230376151711744, (2163681007405 : ℚ) / 1152921504606846976⟩], ![⟨(-86733578998405 : ℚ) / 1152921504606846976, (-18500449155545 : ℚ) / 288230376151711744⟩, ⟨(-513587220636045 : ℚ) / 1152921504606846976, (-485861405181239 : ℚ) / 1152921504606846976⟩, ⟨(-120371251654697 : ℚ) / 288230376151711744, (-227047371719957 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg4Trace.Q2.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

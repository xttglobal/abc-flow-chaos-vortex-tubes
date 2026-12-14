/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState44
import ABCFlow.Leg2Data.Q0TangentState43
import ABCFlow.Leg2Trace.Q0Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(56092590880951 : ℚ) / 1152921504606846976, (65611236283455 : ℚ) / 1152921504606846976⟩, ⟨(-21235566169703 : ℚ) / 576460752303423488, (-8802381820603 : ℚ) / 288230376151711744⟩, ⟨(9631215419469 : ℚ) / 288230376151711744, (2831111102855 : ℚ) / 72057594037927936⟩], ![⟨(150390689471453 : ℚ) / 576460752303423488, (22326968260405 : ℚ) / 72057594037927936⟩, ⟨(-857352481033697 : ℚ) / 1152921504606846976, (-417812266753941 : ℚ) / 576460752303423488⟩, ⟨(-188604246641353 : ℚ) / 576460752303423488, (-77179154065277 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg2Trace.Q0.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

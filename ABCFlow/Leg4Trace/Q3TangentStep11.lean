/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState12
import ABCFlow.Leg4Data.Q3TangentState11
import ABCFlow.Leg4Trace.Q3Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(155488845411 : ℚ) / 576460752303423488, (478536984377 : ℚ) / 1152921504606846976⟩, ⟨(-1006078138089 : ℚ) / 1152921504606846976, (-865186002789 : ℚ) / 1152921504606846976⟩, ⟨(571765321517 : ℚ) / 576460752303423488, (1190850321183 : ℚ) / 1152921504606846976⟩], ![⟨(-235736372864763 : ℚ) / 1152921504606846976, (-209775129193071 : ℚ) / 1152921504606846976⟩, ⟨(-148729373446295 : ℚ) / 576460752303423488, (-268492597451949 : ℚ) / 1152921504606846976⟩, ⟨(-261092052950089 : ℚ) / 1152921504606846976, (-116127065447933 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg4Trace.Q3.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

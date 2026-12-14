/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState34
import ABCFlow.Leg4Data.Q2TangentState33
import ABCFlow.Leg4Trace.Q2Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(5540326100697 : ℚ) / 576460752303423488, (12773031479601 : ℚ) / 1152921504606846976⟩, ⟨(-2630930832623 : ℚ) / 576460752303423488, (-16574759519 : ℚ) / 4503599627370496⟩, ⟨(4123517898703 : ℚ) / 576460752303423488, (9320324079633 : ℚ) / 1152921504606846976⟩], ![⟨(3800458206321 : ℚ) / 144115188075855872, (40995605892339 : ℚ) / 1152921504606846976⟩, ⟨(-195623305217419 : ℚ) / 288230376151711744, (-386901293209479 : ℚ) / 576460752303423488⟩, ⟨(-348945579915099 : ℚ) / 576460752303423488, (-692361428573205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg4Trace.Q2.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

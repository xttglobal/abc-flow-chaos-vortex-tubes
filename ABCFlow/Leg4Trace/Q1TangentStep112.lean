/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState113
import ABCFlow.Leg4Data.Q1TangentState112
import ABCFlow.Leg4Trace.Q1Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(11754131760995 : ℚ) / 576460752303423488, (43281852673999 : ℚ) / 1152921504606846976⟩, ⟨(-319262145839813 : ℚ) / 1152921504606846976, (-33499123653057 : ℚ) / 144115188075855872⟩, ⟨(-97910982615099 : ℚ) / 288230376151711744, (-347873545861849 : ℚ) / 1152921504606846976⟩], ![⟨(88438857218911 : ℚ) / 576460752303423488, (30964042818507 : ℚ) / 144115188075855872⟩, ⟨(-276093976391215 : ℚ) / 288230376151711744, (-455940049273519 : ℚ) / 576460752303423488⟩, ⟨(-337157256628775 : ℚ) / 288230376151711744, (-597980332662709 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg4Trace.Q1.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

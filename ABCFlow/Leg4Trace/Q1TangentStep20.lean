/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState21
import ABCFlow.Leg4Data.Q1TangentState20
import ABCFlow.Leg4Trace.Q1Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2039743110679 : ℚ) / 1152921504606846976, (1157125071097 : ℚ) / 576460752303423488⟩, ⟨(-142302356273 : ℚ) / 576460752303423488, (-4206113353 : ℚ) / 18014398509481984⟩, ⟨(1081825227077 : ℚ) / 576460752303423488, (2376115701689 : ℚ) / 1152921504606846976⟩], ![⟨(-37640648374503 : ℚ) / 576460752303423488, (-15958287857303 : ℚ) / 288230376151711744⟩, ⟨(-270500751399527 : ℚ) / 576460752303423488, (-513263608422909 : ℚ) / 1152921504606846976⟩, ⟨(-508150863750477 : ℚ) / 1152921504606846976, (-60117991483347 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg4Trace.Q1.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState25
import ABCFlow.Leg7Data.Q2TangentState24
import ABCFlow.Leg7Trace.Q2Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(4091719348633 : ℚ) / 1152921504606846976, (144748618043 : ℚ) / 36028797018963968⟩, ⟨(-721865820959 : ℚ) / 1152921504606846976, (-572881037243 : ℚ) / 1152921504606846976⟩, ⟨(3841977716463 : ℚ) / 1152921504606846976, (529552560467 : ℚ) / 144115188075855872⟩], ![⟨(-8845257690057 : ℚ) / 288230376151711744, (-6759461634583 : ℚ) / 288230376151711744⟩, ⟨(-337588983801235 : ℚ) / 576460752303423488, (-322647296556385 : ℚ) / 576460752303423488⟩, ⟨(-159261101678831 : ℚ) / 288230376151711744, (-609406574752123 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg7Trace.Q2.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

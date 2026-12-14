/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState76
import ABCFlow.Leg4Data.Q1TangentState75
import ABCFlow.Leg4Trace.Q1Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(100815358701353 : ℚ) / 576460752303423488, (57034855769373 : ℚ) / 288230376151711744⟩, ⟨(-118130732191393 : ℚ) / 576460752303423488, (-53732012086395 : ℚ) / 288230376151711744⟩, ⟨(-23695626134793 : ℚ) / 576460752303423488, (-7074674410841 : ℚ) / 1152921504606846976⟩], ![⟨(850571217598445 : ℚ) / 1152921504606846976, (1011160215813485 : ℚ) / 1152921504606846976⟩, ⟨(-634982250628019 : ℚ) / 576460752303423488, (-558666489426651 : ℚ) / 576460752303423488⟩, ⟨(192036482467169 : ℚ) / 1152921504606846976, (24353874962695 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg4Trace.Q1.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

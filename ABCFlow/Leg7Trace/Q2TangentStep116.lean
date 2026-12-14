/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState117
import ABCFlow.Leg7Data.Q2TangentState116
import ABCFlow.Leg7Trace.Q2Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(111379692339417 : ℚ) / 1152921504606846976, (136441105008049 : ℚ) / 1152921504606846976⟩, ⟨(-75812038103321 : ℚ) / 576460752303423488, (-53645202794257 : ℚ) / 576460752303423488⟩, ⟨(-158817830961507 : ℚ) / 576460752303423488, (-303088565339669 : ℚ) / 1152921504606846976⟩], ![⟨(131486924261301 : ℚ) / 288230376151711744, (317192798812703 : ℚ) / 576460752303423488⟩, ⟨(-31197804758751 : ℚ) / 72057594037927936, (-311271347047613 : ℚ) / 1152921504606846976⟩, ⟨(-149456491144939 : ℚ) / 144115188075855872, (-286961535049543 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg7Trace.Q2.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

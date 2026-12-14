/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState8
import ABCFlow.Leg2Data.Q2TangentState7
import ABCFlow.Leg2Trace.Q2Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-340631917431 : ℚ) / 1152921504606846976, (-22979725743 : ℚ) / 144115188075855872⟩, ⟨(-864239080125 : ℚ) / 576460752303423488, (-1602112466539 : ℚ) / 1152921504606846976⟩, ⟨(278402722263 : ℚ) / 288230376151711744, (1194966567217 : ℚ) / 1152921504606846976⟩], ![⟨(-83368596669961 : ℚ) / 288230376151711744, (-310934839848871 : ℚ) / 1152921504606846976⟩, ⟨(-89332409567099 : ℚ) / 576460752303423488, (-138398675042755 : ℚ) / 1152921504606846976⟩, ⟨(-146434499426997 : ℚ) / 1152921504606846976, (-59828526783699 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg2Trace.Q2.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

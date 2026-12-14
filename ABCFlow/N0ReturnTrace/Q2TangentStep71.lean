/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState72
import ABCFlow.N0ReturnData.Q2TangentState71
import ABCFlow.N0ReturnTrace.Q2Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(69744833179145 : ℚ) / 288230376151711744, (320366987674803 : ℚ) / 1152921504606846976⟩, ⟨(-156785781931609 : ℚ) / 576460752303423488, (-34387946643791 : ℚ) / 144115188075855872⟩, ⟨(52513235186493 : ℚ) / 1152921504606846976, (104517543315729 : ℚ) / 1152921504606846976⟩], ![⟨(1311260382750867 : ℚ) / 1152921504606846976, (1562216516429965 : ℚ) / 1152921504606846976⟩, ⟨(-1824394158738945 : ℚ) / 1152921504606846976, (-1572189888487539 : ℚ) / 1152921504606846976⟩, ⟨(703675789546601 : ℚ) / 1152921504606846976, (243848290145127 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.N0ReturnTrace.Q2.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState126
import ABCFlow.N0ReturnData.Q2TangentState125
import ABCFlow.N0ReturnTrace.Q2Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(479518827221369 : ℚ) / 1152921504606846976, (563636793776733 : ℚ) / 1152921504606846976⟩, ⟨(173224712683159 : ℚ) / 576460752303423488, (107128263395675 : ℚ) / 288230376151711744⟩, ⟨(-640888316920095 : ℚ) / 1152921504606846976, (-69728503330817 : ℚ) / 144115188075855872⟩], ![⟨(2098104092768983 : ℚ) / 1152921504606846976, (2496295845991481 : ℚ) / 1152921504606846976⟩, ⟨(1615872017602667 : ℚ) / 1152921504606846976, (999729445282037 : ℚ) / 576460752303423488⟩, ⟨(-2845856050782215 : ℚ) / 1152921504606846976, (-2436241226056827 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.N0ReturnTrace.Q2.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

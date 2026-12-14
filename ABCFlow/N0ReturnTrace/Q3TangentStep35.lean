/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState36
import ABCFlow.N0ReturnData.Q3TangentState35
import ABCFlow.N0ReturnTrace.Q3Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(9027682585391 : ℚ) / 576460752303423488, (10443149440489 : ℚ) / 576460752303423488⟩, ⟨(-2436245448797 : ℚ) / 288230376151711744, (-1982819483567 : ℚ) / 288230376151711744⟩, ⟨(6471126493123 : ℚ) / 576460752303423488, (921834066451 : ℚ) / 72057594037927936⟩], ![⟨(69831806103523 : ℚ) / 1152921504606846976, (86348702804513 : ℚ) / 1152921504606846976⟩, ⟨(-799901507415461 : ℚ) / 1152921504606846976, (-396935441888789 : ℚ) / 576460752303423488⟩, ⟨(-83995025383561 : ℚ) / 144115188075855872, (-327613108300261 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.N0ReturnTrace.Q3.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

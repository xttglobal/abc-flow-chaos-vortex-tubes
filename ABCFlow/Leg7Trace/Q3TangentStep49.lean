/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState50
import ABCFlow.Leg7Data.Q3TangentState49
import ABCFlow.Leg7Trace.Q3Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(288323540153 : ℚ) / 2251799813685248, (86553961306017 : ℚ) / 576460752303423488⟩, ⟨(-127380159936633 : ℚ) / 1152921504606846976, (-53059315714489 : ℚ) / 576460752303423488⟩, ⟨(104777390210285 : ℚ) / 1152921504606846976, (15515534628423 : ℚ) / 144115188075855872⟩], ![⟨(190888180036009 : ℚ) / 288230376151711744, (903245437302463 : ℚ) / 1152921504606846976⟩, ⟨(-621464475002283 : ℚ) / 576460752303423488, (-286818807631835 : ℚ) / 288230376151711744⟩, ⟨(8543872881915 : ℚ) / 144115188075855872, (106450782218051 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg7Trace.Q3.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

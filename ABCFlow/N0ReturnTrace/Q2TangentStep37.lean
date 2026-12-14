/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState38
import ABCFlow.N0ReturnData.Q2TangentState37
import ABCFlow.N0ReturnTrace.Q2Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(24190031156245 : ℚ) / 1152921504606846976, (28076535907707 : ℚ) / 1152921504606846976⟩, ⟨(-14536129164441 : ℚ) / 1152921504606846976, (-5958197308595 : ℚ) / 576460752303423488⟩, ⟨(4219070608631 : ℚ) / 288230376151711744, (2426023905227 : ℚ) / 144115188075855872⟩], ![⟨(104444008005345 : ℚ) / 1152921504606846976, (63233026035093 : ℚ) / 576460752303423488⟩, ⟨(-401828261211841 : ℚ) / 576460752303423488, (-800157589300107 : ℚ) / 1152921504606846976⟩, ⟨(-633777482969185 : ℚ) / 1152921504606846976, (-303140453365677 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.N0ReturnTrace.Q2.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

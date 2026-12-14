/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState85
import ABCFlow.N0ReturnData.Q0TangentState84
import ABCFlow.N0ReturnTrace.Q0Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(33449854349071 : ℚ) / 576460752303423488, (10539177790891 : ℚ) / 144115188075855872⟩, ⟨(-378882587509239 : ℚ) / 1152921504606846976, (-335684762283085 : ℚ) / 1152921504606846976⟩, ⟨(-214632438996669 : ℚ) / 576460752303423488, (-381933918756575 : ℚ) / 1152921504606846976⟩], ![⟨(161895601650293 : ℚ) / 1152921504606846976, (57735194088463 : ℚ) / 288230376151711744⟩, ⟨(-1459728419230435 : ℚ) / 1152921504606846976, (-5119372149003 : ℚ) / 4503599627370496⟩, ⟨(-1376243674245063 : ℚ) / 1152921504606846976, (-297766310859739 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.N0ReturnTrace.Q0.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

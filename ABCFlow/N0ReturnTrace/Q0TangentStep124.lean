/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState125
import ABCFlow.N0ReturnData.Q0TangentState124
import ABCFlow.N0ReturnTrace.Q0Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(207361178359253 : ℚ) / 576460752303423488, (490300418016521 : ℚ) / 1152921504606846976⟩, ⟨(279936099906301 : ℚ) / 1152921504606846976, (356320991543861 : ℚ) / 1152921504606846976⟩, ⟨(-570135896076513 : ℚ) / 1152921504606846976, (-247651409881421 : ℚ) / 576460752303423488⟩], ![⟨(1803752689021961 : ℚ) / 1152921504606846976, (2157778682292609 : ℚ) / 1152921504606846976⟩, ⟨(658648216541005 : ℚ) / 576460752303423488, (417394949209689 : ℚ) / 288230376151711744⟩, ⟨(-2504256130167197 : ℚ) / 1152921504606846976, (-2136421517689017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.N0ReturnTrace.Q0.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

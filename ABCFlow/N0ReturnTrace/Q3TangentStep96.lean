/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState97
import ABCFlow.N0ReturnData.Q3TangentState96
import ABCFlow.N0ReturnTrace.Q3Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-255957527874135 : ℚ) / 1152921504606846976, (-117374761721623 : ℚ) / 576460752303423488⟩, ⟨(-1224879133537657 : ℚ) / 1152921504606846976, (-1175885808920357 : ℚ) / 1152921504606846976⟩, ⟨(-636627290186065 : ℚ) / 576460752303423488, (-152329075187359 : ℚ) / 144115188075855872⟩], ![⟨(-881669650125899 : ℚ) / 1152921504606846976, (-816741429196509 : ℚ) / 1152921504606846976⟩, ⟨(-4447644316908813 : ℚ) / 1152921504606846976, (-531364181603107 : ℚ) / 144115188075855872⟩, ⟨(-4489969073749797 : ℚ) / 1152921504606846976, (-2132725686563549 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.N0ReturnTrace.Q3.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

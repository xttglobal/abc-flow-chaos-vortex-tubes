/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState53
import ABCFlow.N0ReturnData.Q3TangentState52
import ABCFlow.N0ReturnTrace.Q3Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(248279607696673 : ℚ) / 1152921504606846976, (36184227252331 : ℚ) / 144115188075855872⟩, ⟨(-58049787558183 : ℚ) / 288230376151711744, (-97569265269165 : ℚ) / 576460752303423488⟩, ⟨(91922520457107 : ℚ) / 576460752303423488, (216289424990911 : ℚ) / 1152921504606846976⟩], ![⟨(1344331157468397 : ℚ) / 1152921504606846976, (788627690578295 : ℚ) / 576460752303423488⟩, ⟨(-1732824973022685 : ℚ) / 1152921504606846976, (-1535644412653685 : ℚ) / 1152921504606846976⟩, ⟨(722199955712853 : ℚ) / 1152921504606846976, (946160129704275 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.N0ReturnTrace.Q3.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

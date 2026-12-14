/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState10
import ABCFlow.N0ReturnData.Q1TangentState9
import ABCFlow.N0ReturnTrace.Q1Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-15097519983 : ℚ) / 1152921504606846976, (183513508161 : ℚ) / 1152921504606846976⟩, ⟨(-1569596507069 : ℚ) / 1152921504606846976, (-1397000565035 : ℚ) / 1152921504606846976⟩, ⟨(164582222431 : ℚ) / 144115188075855872, (682021075075 : ℚ) / 576460752303423488⟩], ![⟨(-35843760457561 : ℚ) / 144115188075855872, (-130225551111975 : ℚ) / 576460752303423488⟩, ⟨(-242422039142493 : ℚ) / 1152921504606846976, (-208964570361391 : ℚ) / 1152921504606846976⟩, ⟨(-202783675654543 : ℚ) / 1152921504606846976, (-86993892697885 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.N0ReturnTrace.Q1.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

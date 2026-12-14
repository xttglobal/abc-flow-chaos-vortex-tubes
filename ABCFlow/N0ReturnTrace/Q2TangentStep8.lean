/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState9
import ABCFlow.N0ReturnData.Q2TangentState8
import ABCFlow.N0ReturnTrace.Q2Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-25014831057 : ℚ) / 144115188075855872, (-6326339187 : ℚ) / 576460752303423488⟩, ⟨(-1726029920569 : ℚ) / 1152921504606846976, (-1565673604631 : ℚ) / 1152921504606846976⟩, ⟨(1264156805881 : ℚ) / 1152921504606846976, (1326535359563 : ℚ) / 1152921504606846976⟩], ![⟨(-77848332247371 : ℚ) / 288230376151711744, (-143122078918217 : ℚ) / 576460752303423488⟩, ⟨(-211941143113735 : ℚ) / 1152921504606846976, (-175219779772909 : ℚ) / 1152921504606846976⟩, ⟨(-2723902640723 : ℚ) / 18014398509481984, (-73078111037971 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.N0ReturnTrace.Q2.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

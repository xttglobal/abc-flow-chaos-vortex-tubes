/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState67
import ABCFlow.N0ReturnData.Q1TangentState66
import ABCFlow.N0ReturnTrace.Q1Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(252003177983219 : ℚ) / 576460752303423488, (280983763421611 : ℚ) / 576460752303423488⟩, ⟨(-539427958460125 : ℚ) / 1152921504606846976, (-485410706617859 : ℚ) / 1152921504606846976⟩, ⟨(322729224588671 : ℚ) / 1152921504606846976, (384789771892025 : ℚ) / 1152921504606846976⟩], ![⟨(165291970720077 : ℚ) / 72057594037927936, (2995004194817729 : ℚ) / 1152921504606846976⟩, ⟨(-3250601082750061 : ℚ) / 1152921504606846976, (-1453709831819401 : ℚ) / 576460752303423488⟩, ⟨(1053681631861629 : ℚ) / 576460752303423488, (2436181693682951 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.N0ReturnTrace.Q1.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

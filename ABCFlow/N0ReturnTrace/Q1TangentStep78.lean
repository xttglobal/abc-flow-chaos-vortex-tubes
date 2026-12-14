/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState79
import ABCFlow.N0ReturnData.Q1TangentState78
import ABCFlow.N0ReturnTrace.Q1Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(146402389390501 : ℚ) / 1152921504606846976, (40166148419997 : ℚ) / 288230376151711744⟩, ⟨(-219885473901049 : ℚ) / 1152921504606846976, (-106144183935399 : ℚ) / 576460752303423488⟩, ⟨(-198264337553113 : ℚ) / 1152921504606846976, (-20647088647841 : ℚ) / 144115188075855872⟩], ![⟨(129408813105949 : ℚ) / 288230376151711744, (602915155033011 : ℚ) / 1152921504606846976⟩, ⟨(-256077681247483 : ℚ) / 288230376151711744, (-493927296283595 : ℚ) / 576460752303423488⟩, ⟨(-476325488896479 : ℚ) / 1152921504606846976, (-327564356146869 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.N0ReturnTrace.Q1.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

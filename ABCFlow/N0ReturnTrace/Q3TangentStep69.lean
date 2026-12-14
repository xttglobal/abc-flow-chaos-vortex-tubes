/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState70
import ABCFlow.N0ReturnData.Q3TangentState69
import ABCFlow.N0ReturnTrace.Q3Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(354273328201065 : ℚ) / 1152921504606846976, (25427616114423 : ℚ) / 72057594037927936⟩, ⟨(-197060234013809 : ℚ) / 576460752303423488, (-172065355704771 : ℚ) / 576460752303423488⟩, ⟨(150768785150997 : ℚ) / 1152921504606846976, (210787826660333 : ℚ) / 1152921504606846976⟩], ![⟨(1765948482906861 : ℚ) / 1152921504606846976, (2083954502424249 : ℚ) / 1152921504606846976⟩, ⟨(-36683149961137 : ℚ) / 18014398509481984, (-2027792243069925 : ℚ) / 1152921504606846976⟩, ⟨(606520386090807 : ℚ) / 576460752303423488, (1532717350464401 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.N0ReturnTrace.Q3.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

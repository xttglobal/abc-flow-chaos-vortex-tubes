/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState14
import ABCFlow.N0ReturnData.Q3TangentState13
import ABCFlow.N0ReturnTrace.Q3Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(795441149025 : ℚ) / 1152921504606846976, (1004423461447 : ℚ) / 1152921504606846976⟩, ⟨(-915992237061 : ℚ) / 1152921504606846976, (-760377932093 : ℚ) / 1152921504606846976⟩, ⟨(96252753483 : ℚ) / 72057594037927936, (816609013433 : ℚ) / 576460752303423488⟩], ![⟨(-93765186882467 : ℚ) / 576460752303423488, (-164040119328863 : ℚ) / 1152921504606846976⟩, ⟨(-175534554134677 : ℚ) / 576460752303423488, (-324188748429037 : ℚ) / 1152921504606846976⟩, ⟨(-316053542695011 : ℚ) / 1152921504606846976, (-287833269793047 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.N0ReturnTrace.Q3.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

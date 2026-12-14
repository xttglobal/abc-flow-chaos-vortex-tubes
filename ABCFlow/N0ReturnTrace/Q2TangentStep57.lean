/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState58
import ABCFlow.N0ReturnData.Q2TangentState57
import ABCFlow.N0ReturnTrace.Q2Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(500648876261973 : ℚ) / 1152921504606846976, (280255951783757 : ℚ) / 576460752303423488⟩, ⟨(-492468921140949 : ℚ) / 1152921504606846976, (-432813984779527 : ℚ) / 1152921504606846976⟩, ⟨(48025791377663 : ℚ) / 144115188075855872, (843931748169 : ℚ) / 2251799813685248⟩], ![⟨(1373367767219017 : ℚ) / 576460752303423488, (3087678871628621 : ℚ) / 1152921504606846976⟩, ⟨(-1574485987909807 : ℚ) / 576460752303423488, (-2814385451810669 : ℚ) / 1152921504606846976⟩, ⟨(2062242682518415 : ℚ) / 1152921504606846976, (2382943363179689 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.N0ReturnTrace.Q2.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState122
import ABCFlow.N0ReturnData.Q0TangentState121
import ABCFlow.N0ReturnTrace.Q0Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(65607683785313 : ℚ) / 288230376151711744, (39049056768305 : ℚ) / 144115188075855872⟩, ⟨(109779399417657 : ℚ) / 1152921504606846976, (167006858463041 : ℚ) / 1152921504606846976⟩, ⟨(-401464971593339 : ℚ) / 1152921504606846976, (-354873469424877 : ℚ) / 1152921504606846976⟩], ![⟨(573973904909083 : ℚ) / 576460752303423488, (1378961343433251 : ℚ) / 1152921504606846976⟩, ⟨(582333347923303 : ℚ) / 1152921504606846976, (839385605881409 : ℚ) / 1152921504606846976⟩, ⟨(-1723558260510791 : ℚ) / 1152921504606846976, (-92942642853517 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.N0ReturnTrace.Q0.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

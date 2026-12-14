/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState14
import ABCFlow.N0ReturnData.Q2TangentState13
import ABCFlow.N0ReturnTrace.Q2Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(397740615955 : ℚ) / 576460752303423488, (1004486045627 : ℚ) / 1152921504606846976⟩, ⟨(-457936335439 : ℚ) / 576460752303423488, (-760240147475 : ℚ) / 1152921504606846976⟩, ⟨(1540243580367 : ℚ) / 1152921504606846976, (1633443401099 : ℚ) / 1152921504606846976⟩], ![⟨(-187555479184409 : ℚ) / 1152921504606846976, (-164066053159989 : ℚ) / 1152921504606846976⟩, ⟨(-351053471446411 : ℚ) / 1152921504606846976, (-40522405138105 : ℚ) / 144115188075855872⟩, ⟨(-315996924864459 : ℚ) / 1152921504606846976, (-71944644901485 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.N0ReturnTrace.Q2.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState96
import ABCFlow.N0ReturnData.Q0TangentState95
import ABCFlow.N0ReturnTrace.Q0Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-244127496676375 : ℚ) / 1152921504606846976, (-107952418480029 : ℚ) / 576460752303423488⟩, ⟨(-1207658558775167 : ℚ) / 1152921504606846976, (-567017854893609 : ℚ) / 576460752303423488⟩, ⟨(-156125407658767 : ℚ) / 144115188075855872, (-1172003675298813 : ℚ) / 1152921504606846976⟩], ![⟨(-845071849319465 : ℚ) / 1152921504606846976, (-189034578141957 : ℚ) / 288230376151711744⟩, ⟨(-4335618048982577 : ℚ) / 1152921504606846976, (-4055070169137607 : ℚ) / 1152921504606846976⟩, ⟨(-2172673322926165 : ℚ) / 576460752303423488, (-4044655632211921 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.N0ReturnTrace.Q0.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

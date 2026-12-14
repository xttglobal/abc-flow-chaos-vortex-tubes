/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState16
import ABCFlow.N0ReturnData.Q2TangentState15
import ABCFlow.N0ReturnTrace.Q2Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1218316806323 : ℚ) / 1152921504606846976, (1440790987119 : ℚ) / 1152921504606846976⟩, ⟨(-327072631699 : ℚ) / 576460752303423488, (-132556979269 : ℚ) / 288230376151711744⟩, ⟨(1746765475783 : ℚ) / 1152921504606846976, (1882660818715 : ℚ) / 1152921504606846976⟩], ![⟨(-146341519459333 : ℚ) / 1152921504606846976, (-126652953997831 : ℚ) / 1152921504606846976⟩, ⟨(-101076777634235 : ℚ) / 288230376151711744, (-377477500843055 : ℚ) / 1152921504606846976⟩, ⟨(-370942021704119 : ℚ) / 1152921504606846976, (-343279319378593 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.N0ReturnTrace.Q2.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

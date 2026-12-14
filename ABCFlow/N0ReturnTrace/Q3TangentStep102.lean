/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState103
import ABCFlow.N0ReturnData.Q3TangentState102
import ABCFlow.N0ReturnTrace.Q3Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-22239799802049 : ℚ) / 144115188075855872, (-73631010699905 : ℚ) / 576460752303423488⟩, ⟨(-441776098506075 : ℚ) / 576460752303423488, (-782290856899435 : ℚ) / 1152921504606846976⟩, ⟨(-118742775277525 : ℚ) / 144115188075855872, (-846620965454117 : ℚ) / 1152921504606846976⟩], ![⟨(-270682356615877 : ℚ) / 576460752303423488, (-210144487310509 : ℚ) / 576460752303423488⟩, ⟨(-804926915234909 : ℚ) / 288230376151711744, (-2838530733896689 : ℚ) / 1152921504606846976⟩, ⟨(-3355021103929113 : ℚ) / 1152921504606846976, (-1486019324145299 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.N0ReturnTrace.Q3.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

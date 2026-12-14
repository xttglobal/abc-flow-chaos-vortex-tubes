/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState98
import ABCFlow.N0ReturnData.Q2TangentState97
import ABCFlow.N0ReturnTrace.Q2Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-128427592212045 : ℚ) / 576460752303423488, (-30619144507059 : ℚ) / 144115188075855872⟩, ⟨(-150994854361949 : ℚ) / 144115188075855872, (-295289167328797 : ℚ) / 288230376151711744⟩, ⟨(-629338092651153 : ℚ) / 576460752303423488, (-1234982540006801 : ℚ) / 1152921504606846976⟩], ![⟨(-108146468830245 : ℚ) / 144115188075855872, (-833352598039733 : ℚ) / 1152921504606846976⟩, ⟨(-4369905799901895 : ℚ) / 1152921504606846976, (-1062343165620351 : ℚ) / 288230376151711744⟩, ⟨(-4424147541056799 : ℚ) / 1152921504606846976, (-4310831310865179 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.N0ReturnTrace.Q2.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

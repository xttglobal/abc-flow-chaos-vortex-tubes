/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState51
import ABCFlow.N0ReturnData.Q2TangentState50
import ABCFlow.N0ReturnTrace.Q2Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(90853360850823 : ℚ) / 576460752303423488, (106384843318371 : ℚ) / 576460752303423488⟩, ⟨(-163805708995565 : ℚ) / 1152921504606846976, (-68433344159645 : ℚ) / 576460752303423488⟩, ⟨(16504069087815 : ℚ) / 144115188075855872, (78061620733057 : ℚ) / 576460752303423488⟩], ![⟨(971671746998953 : ℚ) / 1152921504606846976, (1146178386719299 : ℚ) / 1152921504606846976⟩, ⟨(-1374962315765897 : ℚ) / 1152921504606846976, (-309907403966231 : ℚ) / 288230376151711744⟩, ⟨(354471867784899 : ℚ) / 1152921504606846976, (131881008842453 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.N0ReturnTrace.Q2.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

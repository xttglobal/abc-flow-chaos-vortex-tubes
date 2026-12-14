/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState45
import ABCFlow.N0ReturnData.Q2TangentState44
import ABCFlow.N0ReturnTrace.Q2Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(35195800013469 : ℚ) / 576460752303423488, (82407706415669 : ℚ) / 1152921504606846976⟩, ⟨(-54868747330151 : ℚ) / 1152921504606846976, (-45531420121343 : ℚ) / 1152921504606846976⟩, ⟨(48578571522443 : ℚ) / 1152921504606846976, (57252304074865 : ℚ) / 1152921504606846976⟩], ![⟨(44805227392509 : ℚ) / 144115188075855872, (106315682742417 : ℚ) / 288230376151711744⟩, ⟨(-889420344098301 : ℚ) / 1152921504606846976, (-214775449254203 : ℚ) / 288230376151711744⟩, ⟨(-309317273754723 : ℚ) / 1152921504606846976, (-57783987320899 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.N0ReturnTrace.Q2.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

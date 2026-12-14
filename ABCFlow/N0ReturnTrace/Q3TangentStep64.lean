/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState65
import ABCFlow.N0ReturnData.Q3TangentState64
import ABCFlow.N0ReturnTrace.Q3Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(152758391991289 : ℚ) / 288230376151711744, (328567206142205 : ℚ) / 576460752303423488⟩, ⟨(-623051783771759 : ℚ) / 1152921504606846976, (-145840757515199 : ℚ) / 288230376151711744⟩, ⟨(437300518708063 : ℚ) / 1152921504606846976, (242841439055491 : ℚ) / 576460752303423488⟩], ![⟨(824336231824023 : ℚ) / 288230376151711744, (447867820514107 : ℚ) / 144115188075855872⟩, ⟨(-3799299321823607 : ℚ) / 1152921504606846976, (-3537902345306155 : ℚ) / 1152921504606846976⟩, ⟨(2710385063661349 : ℚ) / 1152921504606846976, (2957790097731481 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.N0ReturnTrace.Q3.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState20
import ABCFlow.N0ReturnData.Q3TangentState19
import ABCFlow.N0ReturnTrace.Q3Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1100524656965 : ℚ) / 576460752303423488, (2503246112077 : ℚ) / 1152921504606846976⟩, ⟨(-89700179969 : ℚ) / 288230376151711744, (-315047779559 : ℚ) / 1152921504606846976⟩, ⟨(2429009579401 : ℚ) / 1152921504606846976, (1331035713313 : ℚ) / 576460752303423488⟩], ![⟨(-21241650940395 : ℚ) / 288230376151711744, (-18000672048417 : ℚ) / 288230376151711744⟩, ⟨(-64243946390661 : ℚ) / 144115188075855872, (-486177290592153 : ℚ) / 1152921504606846976⟩, ⟨(-479581762171563 : ℚ) / 1152921504606846976, (-226170397717589 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.N0ReturnTrace.Q3.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState51
import ABCFlow.N0ReturnData.Q3TangentState50
import ABCFlow.N0ReturnTrace.Q3Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(90808756454669 : ℚ) / 576460752303423488, (212667764394737 : ℚ) / 1152921504606846976⟩, ⟨(-163698861490289 : ℚ) / 1152921504606846976, (-68387549654183 : ℚ) / 576460752303423488⟩, ⟨(131955118316573 : ℚ) / 1152921504606846976, (78017102709215 : ℚ) / 576460752303423488⟩], ![⟨(243417980472221 : ℚ) / 288230376151711744, (1148530398438645 : ℚ) / 1152921504606846976⟩, ⟨(-1377079563902045 : ℚ) / 1152921504606846976, (-155186451915531 : ℚ) / 144115188075855872⟩, ⟨(355268086872133 : ℚ) / 1152921504606846976, (528597242622517 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.N0ReturnTrace.Q3.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState98
import ABCFlow.Leg8Data.Q3TangentState97
import ABCFlow.Leg8Trace.Q3Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-138286023601649 : ℚ) / 576460752303423488, (-131281959588393 : ℚ) / 576460752303423488⟩, ⟨(-649796684479015 : ℚ) / 576460752303423488, (-318627206942111 : ℚ) / 288230376151711744⟩, ⟨(-1357218567627911 : ℚ) / 1152921504606846976, (-1327573651223715 : ℚ) / 1152921504606846976⟩], ![⟨(-110316936831211 : ℚ) / 144115188075855872, (-13218584530715 : ℚ) / 18014398509481984⟩, ⟨(-2221557535941751 : ℚ) / 576460752303423488, (-2166346769935255 : ℚ) / 576460752303423488⟩, ⟨(-563532940980921 : ℚ) / 144115188075855872, (-2189282109998471 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg8Trace.Q3.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState98
import ABCFlow.Leg7Data.Q0TangentState97
import ABCFlow.Leg7Trace.Q0Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-288832675953159 : ℚ) / 1152921504606846976, (-264111472939481 : ℚ) / 1152921504606846976⟩, ⟨(-1390696909053585 : ℚ) / 1152921504606846976, (-1332046052831663 : ℚ) / 1152921504606846976⟩, ⟨(-722107486469065 : ℚ) / 576460752303423488, (-1379354163231139 : ℚ) / 1152921504606846976⟩], ![⟨(-969711815509577 : ℚ) / 1152921504606846976, (-223789740314979 : ℚ) / 288230376151711744⟩, ⟨(-1228573562689039 : ℚ) / 288230376151711744, (-2340837945221103 : ℚ) / 576460752303423488⟩, ⟨(-2475437931403419 : ℚ) / 576460752303423488, (-2344053791182143 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg7Trace.Q0.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState83
import ABCFlow.Leg7Data.Q3TangentState82
import ABCFlow.Leg7Trace.Q3Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(128357386791929 : ℚ) / 1152921504606846976, (35757156663183 : ℚ) / 288230376151711744⟩, ⟨(-153672478694443 : ℚ) / 576460752303423488, (-140698520012559 : ℚ) / 576460752303423488⟩, ⟨(-84527114135189 : ℚ) / 288230376151711744, (-296502440258311 : ℚ) / 1152921504606846976⟩], ![⟨(391905638471377 : ℚ) / 1152921504606846976, (465862127532163 : ℚ) / 1152921504606846976⟩, ⟨(-315986853069019 : ℚ) / 288230376151711744, (-296425720301175 : ℚ) / 288230376151711744⟩, ⟨(-31096134285305 : ℚ) / 36028797018963968, (-824816034271115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg7Trace.Q3.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

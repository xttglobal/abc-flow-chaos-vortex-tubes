/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState98
import ABCFlow.Leg8Data.Q1TangentState97
import ABCFlow.Leg8Trace.Q1Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-276017235235227 : ℚ) / 1152921504606846976, (-131115477822273 : ℚ) / 576460752303423488⟩, ⟨(-648559179741685 : ℚ) / 576460752303423488, (-1271444884780445 : ℚ) / 1152921504606846976⟩, ⟨(-1354127169938167 : ℚ) / 1152921504606846976, (-10353211807295 : ℚ) / 9007199254740992⟩], ![⟨(-54556526388429 : ℚ) / 72057594037927936, (-837473960774389 : ℚ) / 1152921504606846976⟩, ⟨(-2199581493535555 : ℚ) / 576460752303423488, (-4287595871555259 : ℚ) / 1152921504606846976⟩, ⟨(-1115262538348977 : ℚ) / 288230376151711744, (-2167369994442443 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg8Trace.Q1.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState40
import ABCFlow.Leg2Data.Q1TangentState39
import ABCFlow.Leg2Trace.Q1Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(30356770241027 : ℚ) / 1152921504606846976, (17669969682467 : ℚ) / 576460752303423488⟩, ⟨(-4988890218555 : ℚ) / 288230376151711744, (-8221883325627 : ℚ) / 576460752303423488⟩, ⟨(10425747938773 : ℚ) / 576460752303423488, (6046911989395 : ℚ) / 288230376151711744⟩], ![⟨(150528672285743 : ℚ) / 1152921504606846976, (90169382324779 : ℚ) / 576460752303423488⟩, ⟨(-202071856830745 : ℚ) / 288230376151711744, (-803721190620923 : ℚ) / 1152921504606846976⟩, ⟨(-143350657947931 : ℚ) / 288230376151711744, (-8346094783147 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg2Trace.Q1.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

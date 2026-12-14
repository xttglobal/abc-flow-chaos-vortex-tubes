/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState89
import ABCFlow.Leg8Data.Q3TangentState88
import ABCFlow.Leg8Trace.Q3Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-25993376127519 : ℚ) / 1152921504606846976, (2480645367203 : ℚ) / 576460752303423488⟩, ⟨(-671224174522845 : ℚ) / 1152921504606846976, (-588325126910371 : ℚ) / 1152921504606846976⟩, ⟨(-720780769063935 : ℚ) / 1152921504606846976, (-641714249016113 : ℚ) / 1152921504606846976⟩], ![⟨(-158892519737445 : ℚ) / 1152921504606846976, (-29107404997535 : ℚ) / 576460752303423488⟩, ⟨(-588431555206357 : ℚ) / 288230376151711744, (-2068401867123741 : ℚ) / 1152921504606846976⟩, ⟨(-2315652301772405 : ℚ) / 1152921504606846976, (-2029247325267505 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg8Trace.Q3.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState10
import ABCFlow.Leg3Data.Q3TangentState9
import ABCFlow.Leg3Trace.Q3Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-13301091643 : ℚ) / 1152921504606846976, (39682206985 : ℚ) / 288230376151711744⟩, ⟨(-1359582608195 : ℚ) / 1152921504606846976, (-605083872889 : ℚ) / 576460752303423488⟩, ⟨(569936895627 : ℚ) / 576460752303423488, (1180861696191 : ℚ) / 1152921504606846976⟩], ![⟨(-71680227155435 : ℚ) / 288230376151711744, (-130216716912521 : ℚ) / 576460752303423488⟩, ⟨(-242330332891245 : ℚ) / 1152921504606846976, (-208861451722255 : ℚ) / 1152921504606846976⟩, ⟨(-50736122211005 : ℚ) / 288230376151711744, (-174143892704003 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg3Trace.Q3.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

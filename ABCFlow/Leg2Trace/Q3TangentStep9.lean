/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState10
import ABCFlow.Leg2Data.Q3TangentState9
import ABCFlow.Leg2Trace.Q3Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-14017253941 : ℚ) / 1152921504606846976, (85375440119 : ℚ) / 576460752303423488⟩, ⟨(-730151396441 : ℚ) / 576460752303423488, (-649875300965 : ℚ) / 576460752303423488⟩, ⟨(1224781271087 : ℚ) / 1152921504606846976, (1268846999189 : ℚ) / 1152921504606846976⟩], ![⟨(-286721611466675 : ℚ) / 1152921504606846976, (-130210458748717 : ℚ) / 576460752303423488⟩, ⟨(-242417094213761 : ℚ) / 1152921504606846976, (-208959184941749 : ℚ) / 1152921504606846976⟩, ⟨(-202848865436347 : ℚ) / 1152921504606846976, (-21756468201269 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg2Trace.Q3.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

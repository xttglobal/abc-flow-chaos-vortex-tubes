/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState83
import ABCFlow.Leg6Data.Q0TangentState82
import ABCFlow.Leg6Trace.Q0Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(-19611262846877 : ℚ) / 1152921504606846976, (-2160981668317 : ℚ) / 144115188075855872⟩, ⟨(-29770676222789 : ℚ) / 576460752303423488, (-58813931278751 : ℚ) / 1152921504606846976⟩, ⟨(-21201618563089 : ℚ) / 576460752303423488, (-9258904521055 : ℚ) / 288230376151711744⟩], ![⟨(-26888985677231 : ℚ) / 288230376151711744, (-632647239203 : ℚ) / 9007199254740992⟩, ⟨(-855337894805637 : ℚ) / 1152921504606846976, (-839880203862071 : ℚ) / 1152921504606846976⟩, ⟨(-157028643369773 : ℚ) / 288230376151711744, (-565420907369515 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg6Trace.Q0.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

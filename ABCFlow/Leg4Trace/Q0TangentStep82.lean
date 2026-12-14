/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState83
import ABCFlow.Leg4Data.Q0TangentState82
import ABCFlow.Leg4Trace.Q0Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(113449906257549 : ℚ) / 1152921504606846976, (62283463173233 : ℚ) / 576460752303423488⟩, ⟨(-62860055022887 : ℚ) / 288230376151711744, (-231553329492893 : ℚ) / 1152921504606846976⟩, ⟨(-273911712967509 : ℚ) / 1152921504606846976, (-239495589557349 : ℚ) / 1152921504606846976⟩], ![⟨(351378553030955 : ℚ) / 1152921504606846976, (410964249383881 : ℚ) / 1152921504606846976⟩, ⟨(-252328049947413 : ℚ) / 288230376151711744, (-954770073936269 : ℚ) / 1152921504606846976⟩, ⟨(-763658410234141 : ℚ) / 1152921504606846976, (-312719449280881 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg4Trace.Q0.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

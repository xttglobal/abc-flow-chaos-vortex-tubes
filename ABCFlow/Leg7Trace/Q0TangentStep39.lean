/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState40
import ABCFlow.Leg7Data.Q0TangentState39
import ABCFlow.Leg7Trace.Q0Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(15689031406457 : ℚ) / 576460752303423488, (36472296353253 : ℚ) / 1152921504606846976⟩, ⟨(-9972488504697 : ℚ) / 576460752303423488, (-16437196477347 : ℚ) / 1152921504606846976⟩, ⟨(21430473368873 : ℚ) / 1152921504606846976, (24783167953011 : ℚ) / 1152921504606846976⟩], ![⟨(69532460860201 : ℚ) / 576460752303423488, (166684502496091 : ℚ) / 1152921504606846976⟩, ⟨(-882934104732049 : ℚ) / 1152921504606846976, (-219716840823497 : ℚ) / 288230376151711744⟩, ⟨(-669407622702131 : ℚ) / 1152921504606846976, (-316776315187941 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg7Trace.Q0.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

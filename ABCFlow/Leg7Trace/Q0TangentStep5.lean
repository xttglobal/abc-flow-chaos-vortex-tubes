/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState6
import ABCFlow.Leg7Data.Q0TangentState5
import ABCFlow.Leg7Trace.Q0Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-321580257827 : ℚ) / 576460752303423488, (-529398182937 : ℚ) / 1152921504606846976⟩, ⟨(-2046183224643 : ℚ) / 1152921504606846976, (-15573892083 : ℚ) / 9007199254740992⟩, ⟨(991982831415 : ℚ) / 1152921504606846976, (143242146159 : ℚ) / 144115188075855872⟩], ![⟨(-362332535086501 : ℚ) / 1152921504606846976, (-348595036065689 : ℚ) / 1152921504606846976⟩, ⟨(-24238249456141 : ℚ) / 288230376151711744, (-50636199769735 : ℚ) / 1152921504606846976⟩, ⟨(-102755100818385 : ℚ) / 1152921504606846976, (-80242668043129 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg7Trace.Q0.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

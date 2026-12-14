/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState6
import ABCFlow.Leg4Data.Q0TangentState5
import ABCFlow.Leg4Trace.Q0Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-504645403745 : ℚ) / 1152921504606846976, (-414635762755 : ℚ) / 1152921504606846976⟩, ⟨(-408582780729 : ℚ) / 288230376151711744, (-1590697240551 : ℚ) / 1152921504606846976⟩, ⟨(801929986221 : ℚ) / 1152921504606846976, (463437230071 : ℚ) / 576460752303423488⟩], ![⟨(-364669222213461 : ℚ) / 1152921504606846976, (-351152951756737 : ℚ) / 1152921504606846976⟩, ⟨(-100169423297155 : ℚ) / 1152921504606846976, (-26791792123923 : ℚ) / 576460752303423488⟩, ⟨(-96250654669523 : ℚ) / 1152921504606846976, (-9311348830679 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg4Trace.Q0.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

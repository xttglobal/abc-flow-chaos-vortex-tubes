/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState81
import ABCFlow.Leg7Data.Q3TangentState80
import ABCFlow.Leg7Trace.Q3Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(38742916251089 : ℚ) / 288230376151711744, (85088625843791 : ℚ) / 576460752303423488⟩, ⟨(-131595665077113 : ℚ) / 576460752303423488, (-249433824248249 : ℚ) / 1152921504606846976⟩, ⟨(-258397221906389 : ℚ) / 1152921504606846976, (-220181046468387 : ℚ) / 1152921504606846976⟩], ![⟨(519542725700619 : ℚ) / 1152921504606846976, (151735652815511 : ℚ) / 288230376151711744⟩, ⟨(-576571935180525 : ℚ) / 576460752303423488, (-1127236060367119 : ℚ) / 1152921504606846976⟩, ⟨(-678457981284111 : ℚ) / 1152921504606846976, (-513773588984377 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg7Trace.Q3.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

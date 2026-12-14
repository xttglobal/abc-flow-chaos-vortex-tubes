/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState97
import ABCFlow.Leg8Data.Q0TangentState96
import ABCFlow.Leg8Trace.Q0Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-136835651503649 : ℚ) / 576460752303423488, (-250264989791735 : ℚ) / 1152921504606846976⟩, ⟨(-1312701638043551 : ℚ) / 1152921504606846976, (-157215615276135 : ℚ) / 144115188075855872⟩, ⟨(-1363897059355767 : ℚ) / 1152921504606846976, (-1303045187822133 : ℚ) / 1152921504606846976⟩], ![⟨(-438688474469957 : ℚ) / 576460752303423488, (-202613962832081 : ℚ) / 288230376151711744⟩, ⟨(-4433003162933925 : ℚ) / 1152921504606846976, (-4228128926725429 : ℚ) / 1152921504606846976⟩, ⟨(-1117710348798305 : ℚ) / 288230376151711744, (-1059666091220603 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg8Trace.Q0.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

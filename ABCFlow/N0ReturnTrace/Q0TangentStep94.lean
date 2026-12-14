/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState95
import ABCFlow.N0ReturnData.Q0TangentState94
import ABCFlow.N0ReturnTrace.Q0Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-223477169938235 : ℚ) / 1152921504606846976, (-190174442093923 : ℚ) / 1152921504606846976⟩, ⟨(-580671641372919 : ℚ) / 576460752303423488, (-133874231449947 : ℚ) / 144115188075855872⟩, ⟨(-598560239859543 : ℚ) / 576460752303423488, (-8640402460823 : ℚ) / 9007199254740992⟩], ![⟨(-98573574080029 : ℚ) / 144115188075855872, (-681509437341767 : ℚ) / 1152921504606846976⟩, ⟨(-4174106640937029 : ℚ) / 1152921504606846976, (-958964696534823 : ℚ) / 288230376151711744⟩, ⟨(-1039308893978975 : ℚ) / 288230376151711744, (-3807380167356613 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.N0ReturnTrace.Q0.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

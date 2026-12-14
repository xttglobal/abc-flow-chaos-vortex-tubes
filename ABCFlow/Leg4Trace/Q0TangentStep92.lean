/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState93
import ABCFlow.Leg4Data.Q0TangentState92
import ABCFlow.Leg4Trace.Q0Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-45757743739 : ℚ) / 562949953421312, (-30060680539295 : ℚ) / 576460752303423488⟩, ⟨(-208644046303117 : ℚ) / 288230376151711744, (-738141047144515 : ℚ) / 1152921504606846976⟩, ⟨(-869582457191039 : ℚ) / 1152921504606846976, (-777599570647875 : ℚ) / 1152921504606846976⟩], ![⟨(-181206821707845 : ℚ) / 576460752303423488, (-127484989839583 : ℚ) / 576460752303423488⟩, ⟨(-1452486788285723 : ℚ) / 576460752303423488, (-640601027390651 : ℚ) / 288230376151711744⟩, ⟨(-2869768982788113 : ℚ) / 1152921504606846976, (-633047364127037 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg4Trace.Q0.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

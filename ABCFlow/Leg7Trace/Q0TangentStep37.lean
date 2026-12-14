/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState38
import ABCFlow.Leg7Data.Q0TangentState37
import ABCFlow.Leg7Trace.Q0Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(23359607230353 : ℚ) / 1152921504606846976, (27065961768289 : ℚ) / 1152921504606846976⟩, ⟨(-13538264221875 : ℚ) / 1152921504606846976, (-11100493522657 : ℚ) / 1152921504606846976⟩, ⟨(16254042515499 : ℚ) / 1152921504606846976, (18632857278587 : ℚ) / 1152921504606846976⟩], ![⟨(47991434465915 : ℚ) / 576460752303423488, (116359313403469 : ℚ) / 1152921504606846976⟩, ⟨(-219425187199107 : ℚ) / 288230376151711744, (-872229422590051 : ℚ) / 1152921504606846976⟩, ⟨(-721381122512597 : ℚ) / 1152921504606846976, (-174453297639031 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg7Trace.Q0.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

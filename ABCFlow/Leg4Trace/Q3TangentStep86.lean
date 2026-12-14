/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState87
import ABCFlow.Leg4Data.Q3TangentState86
import ABCFlow.Leg4Trace.Q3Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(30528368856343 : ℚ) / 576460752303423488, (38809079573127 : ℚ) / 576460752303423488⟩, ⟨(-389070037719225 : ℚ) / 1152921504606846976, (-85958323728915 : ℚ) / 288230376151711744⟩, ⟨(-439767837425295 : ℚ) / 1152921504606846976, (-97853111887603 : ℚ) / 288230376151711744⟩], ![⟨(36574677194443 : ℚ) / 288230376151711744, (210555865791983 : ℚ) / 1152921504606846976⟩, ⟨(-361796995848595 : ℚ) / 288230376151711744, (-1291761794886253 : ℚ) / 1152921504606846976⟩, ⟨(-1393562153375739 : ℚ) / 1152921504606846976, (-1207959250863499 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg4Trace.Q3.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

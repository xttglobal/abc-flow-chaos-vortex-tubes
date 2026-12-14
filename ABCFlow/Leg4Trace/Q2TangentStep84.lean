/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState85
import ABCFlow.Leg4Data.Q2TangentState84
import ABCFlow.Leg4Trace.Q2Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(90535885552747 : ℚ) / 1152921504606846976, (103405552332427 : ℚ) / 1152921504606846976⟩, ⟨(-76779423328243 : ℚ) / 288230376151711744, (-68957856601389 : ℚ) / 288230376151711744⟩, ⟨(-87283956961057 : ℚ) / 288230376151711744, (-154708039952749 : ℚ) / 576460752303423488⟩], ![⟨(128639562402061 : ℚ) / 576460752303423488, (78502909068499 : ℚ) / 288230376151711744⟩, ⟨(-295003058655633 : ℚ) / 288230376151711744, (-1078862434173189 : ℚ) / 1152921504606846976⟩, ⟨(-264003690301435 : ℚ) / 288230376151711744, (-900448064094683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg4Trace.Q2.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

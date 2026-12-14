/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState53
import ABCFlow.Leg3Data.Q3TangentState52
import ABCFlow.Leg3Trace.Q3Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(26922569974339 : ℚ) / 144115188075855872, (251218321984435 : ℚ) / 1152921504606846976⟩, ⟨(-201404045541459 : ℚ) / 1152921504606846976, (-169197797387825 : ℚ) / 1152921504606846976⟩, ⟨(4988968957461 : ℚ) / 36028797018963968, (46978364357955 : ℚ) / 288230376151711744⟩], ![⟨(329599589796277 : ℚ) / 288230376151711744, (1547544210163509 : ℚ) / 1152921504606846976⟩, ⟨(-1706076180936541 : ℚ) / 1152921504606846976, (-756349425120327 : ℚ) / 576460752303423488⟩, ⟨(351144970129125 : ℚ) / 576460752303423488, (923152241005473 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg3Trace.Q3.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

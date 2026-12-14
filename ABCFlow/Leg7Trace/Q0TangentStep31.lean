/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState32
import ABCFlow.Leg7Data.Q0TangentState31
import ABCFlow.Leg7Trace.Q0Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(5028576325615 : ℚ) / 576460752303423488, (1440445443997 : ℚ) / 144115188075855872⟩, ⟨(-3896280827315 : ℚ) / 1152921504606846976, (-776809292537 : ℚ) / 288230376151711744⟩, ⟨(7857819790747 : ℚ) / 1152921504606846976, (8787916137949 : ℚ) / 1152921504606846976⟩], ![⟨(4844696375235 : ℚ) / 288230376151711744, (28940691918353 : ℚ) / 1152921504606846976⟩, ⟨(-831705469962697 : ℚ) / 1152921504606846976, (-812843040799737 : ℚ) / 1152921504606846976⟩, ⟨(-378752156245169 : ℚ) / 576460752303423488, (-372855804628459 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg7Trace.Q0.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

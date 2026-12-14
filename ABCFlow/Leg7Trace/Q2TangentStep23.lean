/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState24
import ABCFlow.Leg7Data.Q2TangentState23
import ABCFlow.Leg7Trace.Q2Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(452304253883 : ℚ) / 144115188075855872, (4092706198659 : ℚ) / 1152921504606846976⟩, ⟨(-573204012719 : ℚ) / 1152921504606846976, (-117227039195 : ℚ) / 288230376151711744⟩, ⟨(3488473495667 : ℚ) / 1152921504606846976, (480355294251 : ℚ) / 144115188075855872⟩], ![⟨(-21860319960729 : ℚ) / 576460752303423488, (-34813241390335 : ℚ) / 1152921504606846976⟩, ⟨(-646235466686469 : ℚ) / 1152921504606846976, (-615910364447445 : ℚ) / 1152921504606846976⟩, ⟨(-610640508626871 : ℚ) / 1152921504606846976, (-582274624501621 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg7Trace.Q2.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

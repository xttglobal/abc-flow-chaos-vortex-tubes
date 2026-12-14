/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState98
import ABCFlow.Leg7Data.Q2TangentState97
import ABCFlow.Leg7Trace.Q2Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-289234185998401 : ℚ) / 1152921504606846976, (-66067874878823 : ℚ) / 288230376151711744⟩, ⟨(-1393569500469445 : ℚ) / 1152921504606846976, (-1334102184943863 : ℚ) / 1152921504606846976⟩, ⟨(-1447013104319499 : ℚ) / 1152921504606846976, (-1381369002777659 : ℚ) / 1152921504606846976⟩], ![⟨(-957819036795 : ℚ) / 1125899906842624, (-56537546572911 : ℚ) / 72057594037927936⟩, ⟨(-4969578155234137 : ℚ) / 1152921504606846976, (-591505749581663 : ℚ) / 144115188075855872⟩, ⟨(-625899218332715 : ℚ) / 144115188075855872, (-2369698665829501 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg7Trace.Q2.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

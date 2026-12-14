/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState125
import ABCFlow.Leg4Data.Q0TangentState124
import ABCFlow.Leg4Trace.Q0Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(337154698633223 : ℚ) / 1152921504606846976, (400735925005829 : ℚ) / 1152921504606846976⟩, ⟨(95679108355763 : ℚ) / 576460752303423488, (260233317033929 : ℚ) / 1152921504606846976⟩, ⟨(-123055097432473 : ℚ) / 288230376151711744, (-53765230885925 : ℚ) / 144115188075855872⟩], ![⟨(1366005859721413 : ℚ) / 1152921504606846976, (1647949037315053 : ℚ) / 1152921504606846976⟩, ⟨(859325299138547 : ℚ) / 1152921504606846976, (1157070592566527 : ℚ) / 1152921504606846976⟩, ⟨(-1999670388065281 : ℚ) / 1152921504606846976, (-426131742211935 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg4Trace.Q0.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

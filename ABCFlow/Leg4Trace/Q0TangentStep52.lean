/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState53
import ABCFlow.Leg4Data.Q0TangentState52
import ABCFlow.Leg4Trace.Q0Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(25625195633663 : ℚ) / 144115188075855872, (239919471958695 : ℚ) / 1152921504606846976⟩, ⟨(-1494974329709 : ℚ) / 9007199254740992, (-160289169164307 : ℚ) / 1152921504606846976⟩, ⟨(76612527144739 : ℚ) / 576460752303423488, (90554187163683 : ℚ) / 576460752303423488⟩], ![⟨(1081672840397803 : ℚ) / 1152921504606846976, (159410550628735 : ℚ) / 144115188075855872⟩, ⟨(-366088887263307 : ℚ) / 288230376151711744, (-1306159080234749 : ℚ) / 1152921504606846976⟩, ⟨(129428149652251 : ℚ) / 288230376151711744, (354623799290379 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg4Trace.Q0.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

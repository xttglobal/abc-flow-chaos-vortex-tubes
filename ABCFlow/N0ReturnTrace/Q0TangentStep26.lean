/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState27
import ABCFlow.N0ReturnData.Q0TangentState26
import ABCFlow.N0ReturnTrace.Q0Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(1329013385439 : ℚ) / 288230376151711744, (6047337826111 : ℚ) / 1152921504606846976⟩, ⟨(-1240021087387 : ℚ) / 1152921504606846976, (-119069043993 : ℚ) / 144115188075855872⟩, ⟨(1186364062893 : ℚ) / 288230376151711744, (2624762811579 : ℚ) / 576460752303423488⟩], ![⟨(-1213350706613 : ℚ) / 72057594037927936, (-2886756520467 : ℚ) / 288230376151711744⟩, ⟨(-346265131254115 : ℚ) / 576460752303423488, (-668500592273247 : ℚ) / 1152921504606846976⟩, ⟨(-643675393200875 : ℚ) / 1152921504606846976, (-155634621711327 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.N0ReturnTrace.Q0.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

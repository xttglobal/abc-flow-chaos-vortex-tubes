/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState54
import ABCFlow.Leg4Data.Q2TangentState53
import ABCFlow.Leg4Trace.Q2Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(119763915640243 : ℚ) / 576460752303423488, (279629179039283 : ℚ) / 1152921504606846976⟩, ⟨(-227258883651025 : ℚ) / 1152921504606846976, (-190963556770937 : ℚ) / 1152921504606846976⟩, ⟨(180753901184319 : ℚ) / 1152921504606846976, (106501021314355 : ℚ) / 576460752303423488⟩], ![⟨(159710964160821 : ℚ) / 144115188075855872, (750925246624471 : ℚ) / 576460752303423488⟩, ⟨(-1657017983595977 : ℚ) / 1152921504606846976, (-733195972344531 : ℚ) / 576460752303423488⟩, ⟨(710362236073315 : ℚ) / 1152921504606846976, (464358751719505 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg4Trace.Q2.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

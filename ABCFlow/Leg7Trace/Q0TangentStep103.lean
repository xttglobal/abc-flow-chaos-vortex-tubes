/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState104
import ABCFlow.Leg7Data.Q0TangentState103
import ABCFlow.Leg7Trace.Q0Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-203135043774469 : ℚ) / 1152921504606846976, (-84091653236259 : ℚ) / 576460752303423488⟩, ⟨(-1010734795860437 : ℚ) / 1152921504606846976, (-447537089324321 : ℚ) / 576460752303423488⟩, ⟨(-1085272234933155 : ℚ) / 1152921504606846976, (-483429485902385 : ℚ) / 576460752303423488⟩], ![⟨(-75091271784945 : ℚ) / 144115188075855872, (-464773571083929 : ℚ) / 1152921504606846976⟩, ⟨(-3585433058554297 : ℚ) / 1152921504606846976, (-789625563751747 : ℚ) / 288230376151711744⟩, ⟨(-3725593461516309 : ℚ) / 1152921504606846976, (-3294751051338391 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg7Trace.Q0.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0

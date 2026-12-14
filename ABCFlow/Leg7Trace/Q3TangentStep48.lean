/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState49
import ABCFlow.Leg7Data.Q3TangentState48
import ABCFlow.Leg7Trace.Q3Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(125978763233925 : ℚ) / 1152921504606846976, (147722011434987 : ℚ) / 1152921504606846976⟩, ⟨(-26552527200159 : ℚ) / 288230376151711744, (-88399078249359 : ℚ) / 1152921504606846976⟩, ⟨(88551244460885 : ℚ) / 1152921504606846976, (13108044995173 : ℚ) / 144115188075855872⟩], ![⟨(323537592879061 : ℚ) / 576460752303423488, (383005962599861 : ℚ) / 576460752303423488⟩, ⟨(-574842753152939 : ℚ) / 576460752303423488, (-1074319041922961 : ℚ) / 1152921504606846976⟩, ⟨(-3563712332243 : ℚ) / 72057594037927936, (34687291394659 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg7Trace.Q3.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

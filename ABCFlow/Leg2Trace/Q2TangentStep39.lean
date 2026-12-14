/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState40
import ABCFlow.Leg2Data.Q2TangentState39
import ABCFlow.Leg2Trace.Q2Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(30343648516307 : ℚ) / 1152921504606846976, (35324259497147 : ℚ) / 1152921504606846976⟩, ⟨(-19941659217337 : ℚ) / 1152921504606846976, (-4108070054661 : ℚ) / 288230376151711744⟩, ⟨(20841690534179 : ℚ) / 1152921504606846976, (24175688017237 : ℚ) / 1152921504606846976⟩], ![⟨(150901545368549 : ℚ) / 1152921504606846976, (180769408860487 : ℚ) / 1152921504606846976⟩, ⟨(-809128872819483 : ℚ) / 1152921504606846976, (-804517587471295 : ℚ) / 1152921504606846976⟩, ⟨(-286899112415997 : ℚ) / 576460752303423488, (-534518696249631 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg2Trace.Q2.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

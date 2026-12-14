/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState59
import ABCFlow.Leg7Data.Q2TangentState58
import ABCFlow.Leg7Trace.Q2Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(561684426302443 : ℚ) / 1152921504606846976, (629608325856219 : ℚ) / 1152921504606846976⟩, ⟨(-138148098618587 : ℚ) / 288230376151711744, (-121157864125105 : ℚ) / 288230376151711744⟩, ⟨(53822139873285 : ℚ) / 144115188075855872, (121233478300679 : ℚ) / 288230376151711744⟩], ![⟨(93924626302201 : ℚ) / 36028797018963968, (3304652802263 : ℚ) / 1125899906842624⟩, ⟨(-1724353807479189 : ℚ) / 576460752303423488, (-1537946665272133 : ℚ) / 576460752303423488⟩, ⟨(2245555324885881 : ℚ) / 1152921504606846976, (2601758393431373 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg7Trace.Q2.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

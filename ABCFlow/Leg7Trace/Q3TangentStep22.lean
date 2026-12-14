/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState23
import ABCFlow.Leg7Data.Q3TangentState22
import ABCFlow.Leg7Trace.Q3Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(800081806151 : ℚ) / 288230376151711744, (226158848721 : ℚ) / 72057594037927936⟩, ⟨(-234488306613 : ℚ) / 576460752303423488, (-50388487185 : ℚ) / 144115188075855872⟩, ⟨(3169954612685 : ℚ) / 1152921504606846976, (3488539979539 : ℚ) / 1152921504606846976⟩], ![⟨(-52582923769163 : ℚ) / 1152921504606846976, (-42945421814167 : ℚ) / 1152921504606846976⟩, ⟨(-616722575558101 : ℚ) / 1152921504606846976, (-146545564997035 : ℚ) / 288230376151711744⟩, ⟨(-583316525619443 : ℚ) / 1152921504606846976, (-277245921021903 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg7Trace.Q3.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

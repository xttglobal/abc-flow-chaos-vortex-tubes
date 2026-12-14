/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState57
import ABCFlow.Leg7Data.Q3TangentState56
import ABCFlow.Leg7Trace.Q3Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(432783834394529 : ℚ) / 1152921504606846976, (496731127090867 : ℚ) / 1152921504606846976⟩, ⟨(-421073485862385 : ℚ) / 1152921504606846976, (-180114147956823 : ℚ) / 576460752303423488⟩, ⟨(163905578622533 : ℚ) / 576460752303423488, (378873374192339 : ℚ) / 1152921504606846976⟩], ![⟨(2311853208499807 : ℚ) / 1152921504606846976, (666844458088239 : ℚ) / 288230376151711744⟩, ⟨(-2749023961785059 : ℚ) / 1152921504606846976, (-2418534303887885 : ℚ) / 1152921504606846976⟩, ⟨(793288031086299 : ℚ) / 576460752303423488, (1920411895147891 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg7Trace.Q3.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

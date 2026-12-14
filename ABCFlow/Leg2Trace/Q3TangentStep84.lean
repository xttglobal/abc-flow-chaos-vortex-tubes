/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState85
import ABCFlow.Leg2Data.Q3TangentState84
import ABCFlow.Leg2Trace.Q3Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(15782008234885 : ℚ) / 288230376151711744, (19819954757287 : ℚ) / 288230376151711744⟩, ⟨(-352311587053119 : ℚ) / 1152921504606846976, (-312243121046133 : ℚ) / 1152921504606846976⟩, ⟨(-3119223157377 : ℚ) / 9007199254740992, (-355239270209029 : ℚ) / 1152921504606846976⟩], ![⟨(41917714898083 : ℚ) / 288230376151711744, (237221475086023 : ℚ) / 1152921504606846976⟩, ⟨(-736198828808973 : ℚ) / 576460752303423488, (-1322358777744259 : ℚ) / 1152921504606846976⟩, ⟨(-1389988737127163 : ℚ) / 1152921504606846976, (-1203262439485403 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg2Trace.Q3.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

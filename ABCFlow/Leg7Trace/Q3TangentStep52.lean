/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState53
import ABCFlow.Leg7Data.Q3TangentState52
import ABCFlow.Leg7Trace.Q3Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(29645824625927 : ℚ) / 144115188075855872, (277343708415513 : ℚ) / 1152921504606846976⟩, ⟨(-217712870906015 : ℚ) / 1152921504606846976, (-182313791921499 : ℚ) / 1152921504606846976⟩, ⟨(173481790322221 : ℚ) / 1152921504606846976, (102436747931147 : ℚ) / 576460752303423488⟩], ![⟨(1247602134940621 : ℚ) / 1152921504606846976, (367303631266887 : ℚ) / 288230376151711744⟩, ⟨(-1680126519013103 : ℚ) / 1152921504606846976, (-1500635540011187 : ℚ) / 1152921504606846976⟩, ⟨(562070067556067 : ℚ) / 1152921504606846976, (777822990425397 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg7Trace.Q3.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

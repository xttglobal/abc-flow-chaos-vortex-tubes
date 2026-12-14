/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState59
import ABCFlow.Leg2Data.Q1TangentState58
import ABCFlow.Leg2Trace.Q1Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(258848305060973 : ℚ) / 576460752303423488, (286690352100463 : ℚ) / 576460752303423488⟩, ⟨(-511474817124399 : ℚ) / 1152921504606846976, (-227816673997073 : ℚ) / 576460752303423488⟩, ⟨(398706981556493 : ℚ) / 1152921504606846976, (443166476202545 : ℚ) / 1152921504606846976⟩], ![⟨(3042542803424555 : ℚ) / 1152921504606846976, (3382225484389349 : ℚ) / 1152921504606846976⟩, ⟨(-3449466646685103 : ℚ) / 1152921504606846976, (-1556622147818709 : ℚ) / 576460752303423488⟩, ⟨(146783008421663 : ℚ) / 72057594037927936, (1334865172698159 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg2Trace.Q1.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

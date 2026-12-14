/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState64
import ABCFlow.Leg3Data.Q1TangentState63
import ABCFlow.Leg3Trace.Q1Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(578445630895697 : ℚ) / 1152921504606846976, (302372951884093 : ℚ) / 576460752303423488⟩, ⟨(-568183308364477 : ℚ) / 1152921504606846976, (-274232758883145 : ℚ) / 576460752303423488⟩, ⟨(429270446428503 : ℚ) / 1152921504606846976, (457934533261485 : ℚ) / 1152921504606846976⟩], ![⟨(885391071708415 : ℚ) / 288230376151711744, (933194179508809 : ℚ) / 288230376151711744⟩, ⟨(-1958048499931413 : ℚ) / 576460752303423488, (-3757008820512231 : ℚ) / 1152921504606846976⟩, ⟨(2932419948308063 : ℚ) / 1152921504606846976, (192793469168911 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg3Trace.Q1.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

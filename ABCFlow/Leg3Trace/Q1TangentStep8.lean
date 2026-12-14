/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState9
import ABCFlow.Leg3Data.Q1TangentState8
import ABCFlow.Leg3Trace.Q1Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-173582696383 : ℚ) / 1152921504606846976, (-11199182107 : ℚ) / 1152921504606846976⟩, ⟨(-1494907463743 : ℚ) / 1152921504606846976, (-1356054881795 : ℚ) / 1152921504606846976⟩, ⟨(547368088815 : ℚ) / 576460752303423488, (574373031553 : ℚ) / 576460752303423488⟩], ![⟨(-311414015562401 : ℚ) / 1152921504606846976, (-143139626921235 : ℚ) / 576460752303423488⟩, ⟨(-211857737961721 : ℚ) / 1152921504606846976, (-175126210762397 : ℚ) / 1152921504606846976⟩, ⟨(-43584677044781 : ℚ) / 288230376151711744, (-73081934359761 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg3Trace.Q1.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

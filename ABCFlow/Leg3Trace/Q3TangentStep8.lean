/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState9
import ABCFlow.Leg3Data.Q3TangentState8
import ABCFlow.Leg3Trace.Q3Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-21696636923 : ℚ) / 144115188075855872, (-11189281251 : ℚ) / 1152921504606846976⟩, ⟨(-1494971372039 : ℚ) / 1152921504606846976, (-169517756517 : ℚ) / 144115188075855872⟩, ⟨(1094548370395 : ℚ) / 1152921504606846976, (143566620247 : ℚ) / 144115188075855872⟩], ![⟨(-311374332740231 : ℚ) / 1152921504606846976, (-286236545237019 : ℚ) / 1152921504606846976⟩, ⟨(-211842586280335 : ℚ) / 1152921504606846976, (-10944524785553 : ℚ) / 72057594037927936⟩, ⟨(-174436477490861 : ℚ) / 1152921504606846976, (-146258752607767 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg3Trace.Q3.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

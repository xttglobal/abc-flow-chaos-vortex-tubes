/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState80
import ABCFlow.Leg3Data.Q3TangentState79
import ABCFlow.Leg3Trace.Q3Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(120449824536079 : ℚ) / 1152921504606846976, (131963712502781 : ℚ) / 1152921504606846976⟩, ⟨(-25316254770755 : ℚ) / 144115188075855872, (-192145752124177 : ℚ) / 1152921504606846976⟩, ⟨(-49799600893135 : ℚ) / 288230376151711744, (-169831492450689 : ℚ) / 1152921504606846976⟩], ![⟨(467671955638637 : ℚ) / 1152921504606846976, (272053090309803 : ℚ) / 576460752303423488⟩, ⟨(-1020056766762687 : ℚ) / 1152921504606846976, (-999869987187815 : ℚ) / 1152921504606846976⟩, ⟨(-594885502959099 : ℚ) / 1152921504606846976, (-56198798299583 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg3Trace.Q3.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

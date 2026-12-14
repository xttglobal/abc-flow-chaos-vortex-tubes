/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState9
import ABCFlow.Leg3Data.Q0TangentState8
import ABCFlow.Leg3Trace.Q0Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-173587509173 : ℚ) / 1152921504606846976, (-11204148807 : ℚ) / 1152921504606846976⟩, ⟨(-373718875867 : ℚ) / 288230376151711744, (-1356011293727 : ℚ) / 1152921504606846976⟩, ⟨(1094830072819 : ℚ) / 1152921504606846976, (1148852604421 : ℚ) / 1152921504606846976⟩], ![⟨(-311433858982717 : ℚ) / 1152921504606846976, (-35787576250707 : ℚ) / 144115188075855872⟩, ⟨(-211865302925103 : ℚ) / 1152921504606846976, (-175133107163779 : ℚ) / 1152921504606846976⟩, ⟨(-174289817481417 : ℚ) / 1152921504606846976, (-73058210910065 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg3Trace.Q0.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

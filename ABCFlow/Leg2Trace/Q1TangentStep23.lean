/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState24
import ABCFlow.Leg2Data.Q1TangentState23
import ABCFlow.Leg2Trace.Q1Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(52963520289 : ℚ) / 18014398509481984, (3841367573621 : ℚ) / 1152921504606846976⟩, ⟨(-528628766541 : ℚ) / 1152921504606846976, (-420128782223 : ℚ) / 1152921504606846976⟩, ⟨(3290183920623 : ℚ) / 1152921504606846976, (3625524996917 : ℚ) / 1152921504606846976⟩], ![⟨(-21912206476309 : ℚ) / 576460752303423488, (-17397588865963 : ℚ) / 576460752303423488⟩, ⟨(-38843276164013 : ℚ) / 72057594037927936, (-37156166914691 : ℚ) / 72057594037927936⟩, ⟨(-581242122685587 : ℚ) / 1152921504606846976, (-277939957361167 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg2Trace.Q1.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

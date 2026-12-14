/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState56
import ABCFlow.Leg8Data.Q3TangentState55
import ABCFlow.Leg8Trace.Q3Step55

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step55 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(204954899880993 : ℚ) / 576460752303423488, (117589253126433 : ℚ) / 288230376151711744⟩, ⟨(-199312466125641 : ℚ) / 576460752303423488, (-341091273791475 : ℚ) / 1152921504606846976⟩, ⟨(310767674283119 : ℚ) / 1152921504606846976, (359025387698181 : ℚ) / 1152921504606846976⟩], ![⟨(2109057759007859 : ℚ) / 1152921504606846976, (304015668733919 : ℚ) / 144115188075855872⟩, ⟨(-2509981788089581 : ℚ) / 1152921504606846976, (-552403409273209 : ℚ) / 288230376151711744⟩, ⟨(181208412113239 : ℚ) / 144115188075855872, (438404556630417 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts ABCFlow.Leg8Trace.Q3.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

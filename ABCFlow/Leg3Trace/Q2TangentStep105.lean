/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState106
import ABCFlow.Leg3Data.Q2TangentState105
import ABCFlow.Leg3Trace.Q2Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-2703110423739 : ℚ) / 36028797018963968, (-60635219462783 : ℚ) / 1152921504606846976⟩, ⟨(-280465589855683 : ℚ) / 576460752303423488, (-483661918213073 : ℚ) / 1152921504606846976⟩, ⟨(-613084848866727 : ℚ) / 1152921504606846976, (-532673088460035 : ℚ) / 1152921504606846976⟩], ![⟨(-60258769410357 : ℚ) / 288230376151711744, (-130249071354483 : ℚ) / 1152921504606846976⟩, ⟨(-288101100043661 : ℚ) / 144115188075855872, (-989008837035003 : ℚ) / 576460752303423488⟩, ⟨(-304554720743081 : ℚ) / 144115188075855872, (-1052531457142481 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg3Trace.Q2.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

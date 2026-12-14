/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState34
import ABCFlow.Leg2Data.Q0TangentState33
import ABCFlow.Leg2Trace.Q0Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(12647607256185 : ℚ) / 1152921504606846976, (7289303452785 : ℚ) / 576460752303423488⟩, ⟨(-6003633095599 : ℚ) / 1152921504606846976, (-604872041599 : ℚ) / 144115188075855872⟩, ⟨(2353460266907 : ℚ) / 288230376151711744, (5317595759663 : ℚ) / 576460752303423488⟩], ![⟨(21292931830961 : ℚ) / 576460752303423488, (13799677023429 : ℚ) / 288230376151711744⟩, ⟨(-394443663891325 : ℚ) / 576460752303423488, (-194769529389871 : ℚ) / 288230376151711744⟩, ⟨(-688189558828809 : ℚ) / 1152921504606846976, (-681264746665727 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg2Trace.Q0.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

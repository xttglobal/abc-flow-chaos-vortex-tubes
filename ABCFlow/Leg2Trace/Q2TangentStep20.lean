/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState21
import ABCFlow.Leg2Data.Q2TangentState20
import ABCFlow.Leg2Trace.Q2Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2329044991045 : ℚ) / 1152921504606846976, (330264337901 : ℚ) / 144115188075855872⟩, ⟨(-158991699173 : ℚ) / 576460752303423488, (-149935742703 : ℚ) / 576460752303423488⟩, ⟨(1238450048993 : ℚ) / 576460752303423488, (2719593178193 : ℚ) / 1152921504606846976⟩], ![⟨(-18318834967975 : ℚ) / 288230376151711744, (-30784530374137 : ℚ) / 576460752303423488⟩, ⟨(-541352748496815 : ℚ) / 1152921504606846976, (-256789825588679 : ℚ) / 576460752303423488⟩, ⟨(-505981138808083 : ℚ) / 1152921504606846976, (-478948963617349 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg2Trace.Q2.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

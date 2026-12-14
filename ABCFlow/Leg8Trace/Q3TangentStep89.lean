/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState90
import ABCFlow.Leg8Data.Q3TangentState89
import ABCFlow.Leg8Trace.Q3Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-59373608219699 : ℚ) / 1152921504606846976, (-12516126998883 : ℚ) / 576460752303423488⟩, ⟨(-190528107570777 : ℚ) / 288230376151711744, (-669614935890667 : ℚ) / 1152921504606846976⟩, ⟨(-201790710428405 : ℚ) / 288230376151711744, (-719455415873209 : ℚ) / 1152921504606846976⟩], ![⟨(-264219443367773 : ℚ) / 1152921504606846976, (-154824627153895 : ℚ) / 1152921504606846976⟩, ⟨(-331845526165777 : ℚ) / 144115188075855872, (-2334693107932575 : ℚ) / 1152921504606846976⟩, ⟨(-1306654079217063 : ℚ) / 576460752303423488, (-2296694578870159 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg8Trace.Q3.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

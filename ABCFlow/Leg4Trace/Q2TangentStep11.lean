/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState12
import ABCFlow.Leg4Data.Q2TangentState11
import ABCFlow.Leg4Trace.Q2Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(310985163803 : ℚ) / 1152921504606846976, (239277838577 : ℚ) / 576460752303423488⟩, ⟨(-1006009008695 : ℚ) / 1152921504606846976, (-432550866423 : ℚ) / 576460752303423488⟩, ⟨(571829280551 : ℚ) / 576460752303423488, (37218580869 : ℚ) / 36028797018963968⟩], ![⟨(-58939928563017 : ℚ) / 288230376151711744, (-52449820850665 : ℚ) / 288230376151711744⟩, ⟨(-297457002970321 : ℚ) / 1152921504606846976, (-268494013064093 : ℚ) / 1152921504606846976⟩, ⟨(-261040205448291 : ℚ) / 1152921504606846976, (-116101554742913 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg4Trace.Q2.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

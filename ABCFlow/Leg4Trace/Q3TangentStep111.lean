/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState112
import ABCFlow.Leg4Data.Q3TangentState111
import ABCFlow.Leg4Trace.Q3Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(2204382137481 : ℚ) / 576460752303423488, (12815844958977 : ℚ) / 576460752303423488⟩, ⟨(-92442893658153 : ℚ) / 288230376151711744, (-312875589338955 : ℚ) / 1152921504606846976⟩, ⟨(-434415431643937 : ℚ) / 1152921504606846976, (-381911018360295 : ℚ) / 1152921504606846976⟩], ![⟨(56015342025709 : ℚ) / 576460752303423488, (187980826238561 : ℚ) / 1152921504606846976⟩, ⟨(-648554855669615 : ℚ) / 576460752303423488, (-1083651211044769 : ℚ) / 1152921504606846976⟩, ⟨(-187656495108787 : ℚ) / 144115188075855872, (-1315471484979853 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg4Trace.Q3.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

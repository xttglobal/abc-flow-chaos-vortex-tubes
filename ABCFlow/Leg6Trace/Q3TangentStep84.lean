/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState85
import ABCFlow.Leg6Data.Q3TangentState84
import ABCFlow.Leg6Trace.Q3Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(-8236640840117 : ℚ) / 576460752303423488, (-29506413847 : ℚ) / 2251799813685248⟩, ⟨(-59411113934285 : ℚ) / 1152921504606846976, (-59100007112127 : ℚ) / 1152921504606846976⟩, ⟨(-51092712338143 : ℚ) / 1152921504606846976, (-2907131156223 : ℚ) / 72057594037927936⟩], ![⟨(-258540015749 : ℚ) / 4503599627370496, (-46304621013639 : ℚ) / 1152921504606846976⟩, ⟨(-894616160851887 : ℚ) / 1152921504606846976, (-54585523795237 : ℚ) / 72057594037927936⟩, ⟨(-730197401019103 : ℚ) / 1152921504606846976, (-676457582488891 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg6Trace.Q3.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

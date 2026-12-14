/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState124
import ABCFlow.Leg3Data.Q3TangentState123
import ABCFlow.Leg3Trace.Q3Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(309002977808555 : ℚ) / 1152921504606846976, (366207186614623 : ℚ) / 1152921504606846976⟩, ⟨(184884891897263 : ℚ) / 1152921504606846976, (245505248680415 : ℚ) / 1152921504606846976⟩, ⟨(-440122387189279 : ℚ) / 1152921504606846976, (-96027052438749 : ℚ) / 288230376151711744⟩], ![⟨(1528073469588273 : ℚ) / 1152921504606846976, (1830521449541777 : ℚ) / 1152921504606846976⟩, ⟨(506310821008497 : ℚ) / 576460752303423488, (1326952156595247 : ℚ) / 1152921504606846976⟩, ⟨(-2179451696987869 : ℚ) / 1152921504606846976, (-1864477068681315 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg3Trace.Q3.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState20
import ABCFlow.Leg3Data.Q2TangentState19
import ABCFlow.Leg3Trace.Q2Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1906659051625 : ℚ) / 1152921504606846976, (2168514120539 : ℚ) / 1152921504606846976⟩, ⟨(-311160606617 : ℚ) / 1152921504606846976, (-136669941145 : ℚ) / 576460752303423488⟩, ⟨(1051877812779 : ℚ) / 576460752303423488, (2305664765595 : ℚ) / 1152921504606846976⟩], ![⟨(-21297178970901 : ℚ) / 288230376151711744, (-36125692081935 : ℚ) / 576460752303423488⟩, ⟨(-513767242428945 : ℚ) / 1152921504606846976, (-243013262311873 : ℚ) / 576460752303423488⟩, ⟨(-239803219581665 : ℚ) / 576460752303423488, (-226183475036601 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg3Trace.Q2.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

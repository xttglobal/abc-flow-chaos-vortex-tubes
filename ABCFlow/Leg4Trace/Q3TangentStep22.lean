/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState23
import ABCFlow.Leg4Data.Q3TangentState22
import ABCFlow.Leg4Trace.Q3Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1310314457969 : ℚ) / 576460752303423488, (2968770538039 : ℚ) / 1152921504606846976⟩, ⟨(-375346174045 : ℚ) / 1152921504606846976, (-156795821501 : ℚ) / 576460752303423488⟩, ⟨(1305571170705 : ℚ) / 576460752303423488, (1437429406647 : ℚ) / 576460752303423488⟩], ![⟨(-55366046218051 : ℚ) / 1152921504606846976, (-45940659922981 : ℚ) / 1152921504606846976⟩, ⟨(-595306482021351 : ℚ) / 1152921504606846976, (-567875316105335 : ℚ) / 1152921504606846976⟩, ⟨(-560188153091935 : ℚ) / 1152921504606846976, (-16680543459839 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg4Trace.Q3.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

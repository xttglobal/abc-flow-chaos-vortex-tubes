/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState104
import ABCFlow.Leg3Data.Q3TangentState103
import ABCFlow.Leg3Trace.Q3Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-135910313691459 : ℚ) / 1152921504606846976, (-108942810470985 : ℚ) / 1152921504606846976⟩, ⟨(-714570097990295 : ℚ) / 1152921504606846976, (-626010343522447 : ℚ) / 1152921504606846976⟩, ⟨(-385695016588061 : ℚ) / 576460752303423488, (-680805912724349 : ℚ) / 1152921504606846976⟩], ![⟨(-224795909237035 : ℚ) / 576460752303423488, (-165448984138413 : ℚ) / 576460752303423488⟩, ⟨(-2940044612569137 : ℚ) / 1152921504606846976, (-2564640387089125 : ℚ) / 1152921504606846976⟩, ⟨(-3074631338121809 : ℚ) / 1152921504606846976, (-1348457805222937 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg3Trace.Q3.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

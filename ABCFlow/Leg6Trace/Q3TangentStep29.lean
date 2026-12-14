/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState30
import ABCFlow.Leg6Data.Q3TangentState29
import ABCFlow.Leg6Trace.Q3Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(830269026131 : ℚ) / 1152921504606846976, (3878241774347 : ℚ) / 1152921504606846976⟩, ⟨(-42896312681003 : ℚ) / 1152921504606846976, (-41648957183843 : ℚ) / 1152921504606846976⟩, ⟨(-19987086970585 : ℚ) / 1152921504606846976, (-18987818310775 : ℚ) / 1152921504606846976⟩], ![⟨(-37052314083797 : ℚ) / 144115188075855872, (-137608861171295 : ℚ) / 576460752303423488⟩, ⟨(1095965211596517 : ℚ) / 1152921504606846976, (1151959308446097 : ℚ) / 1152921504606846976⟩, ⟨(5154106519405 : ℚ) / 4503599627370496, (1376206883066315 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg6Trace.Q3.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

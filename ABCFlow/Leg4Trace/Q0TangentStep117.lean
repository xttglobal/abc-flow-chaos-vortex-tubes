/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState118
import ABCFlow.Leg4Data.Q0TangentState117
import ABCFlow.Leg4Trace.Q0Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(6959984287973 : ℚ) / 72057594037927936, (135066282553221 : ℚ) / 1152921504606846976⟩, ⟨(-59804479629925 : ℚ) / 576460752303423488, (-39436846298845 : ℚ) / 576460752303423488⟩, ⟨(-293349566351615 : ℚ) / 1152921504606846976, (-141850074850989 : ℚ) / 576460752303423488⟩], ![⟨(483365839876303 : ℚ) / 1152921504606846976, (583102426599913 : ℚ) / 1152921504606846976⟩, ⟨(-23002498654173 : ℚ) / 72057594037927936, (-100957533625729 : ℚ) / 576460752303423488⟩, ⟨(-537772978228927 : ℚ) / 576460752303423488, (-1033936214152623 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg4Trace.Q0.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState30
import ABCFlow.Leg4Data.Q2TangentState29
import ABCFlow.Leg4Trace.Q2Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(1601630235277 : ℚ) / 288230376151711744, (7328283153263 : ℚ) / 1152921504606846976⟩, ⟨(-1074787085741 : ℚ) / 576460752303423488, (-1686953259261 : ℚ) / 1152921504606846976⟩, ⟨(5256895186847 : ℚ) / 1152921504606846976, (2928081425619 : ℚ) / 576460752303423488⟩], ![⟨(-2609993360701 : ℚ) / 1152921504606846976, (2462519129623 : ℚ) / 576460752303423488⟩, ⟨(-745010894165267 : ℚ) / 1152921504606846976, (-726737809871049 : ℚ) / 1152921504606846976⟩, ⟨(-689846301781137 : ℚ) / 1152921504606846976, (-337800714195287 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg4Trace.Q2.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

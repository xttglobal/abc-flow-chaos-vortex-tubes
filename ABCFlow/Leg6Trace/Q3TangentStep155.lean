/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState156
import ABCFlow.Leg6Data.Q3TangentState155
import ABCFlow.Leg6Trace.Q3Step155

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step155 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step155
  inputBox := box155
  outputBox := box156
  tubeBox := ![![⟨(310243907177041 : ℚ) / 1152921504606846976, (181789244719753 : ℚ) / 576460752303423488⟩, ⟨(890063922514951 : ℚ) / 576460752303423488, (1930533208653565 : ℚ) / 1152921504606846976⟩, ⟨(1844676910638405 : ℚ) / 1152921504606846976, (499195175289275 : ℚ) / 288230376151711744⟩], ![⟨(-905096115815555 : ℚ) / 1152921504606846976, (-789827301696005 : ℚ) / 1152921504606846976⟩, ⟨(-1220731803372621 : ℚ) / 288230376151711744, (-4449100896928281 : ℚ) / 1152921504606846976⟩, ⟨(-2376433948419983 : ℚ) / 576460752303423488, (-1075104956203203 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step155_accepted : step155.check = true := by
  apply step155.check_of_parts ABCFlow.Leg6Trace.Q3.step155_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

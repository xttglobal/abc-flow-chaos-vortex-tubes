/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState30
import ABCFlow.Leg3Data.Q2TangentState29
import ABCFlow.Leg3Trace.Q2Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(6805433591223 : ℚ) / 1152921504606846976, (7784007771429 : ℚ) / 1152921504606846976⟩, ⟨(-568744945059 : ℚ) / 288230376151711744, (-1783594149837 : ℚ) / 1152921504606846976⟩, ⟨(5590517701581 : ℚ) / 1152921504606846976, (3112960513311 : ℚ) / 576460752303423488⟩], ![⟨(3615804928015 : ℚ) / 1152921504606846976, (12134543589141 : ℚ) / 1152921504606846976⟩, ⟨(-373922846188369 : ℚ) / 576460752303423488, (-729074649556779 : ℚ) / 1152921504606846976⟩, ⟨(-684439814507681 : ℚ) / 1152921504606846976, (-167679458798803 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg3Trace.Q2.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

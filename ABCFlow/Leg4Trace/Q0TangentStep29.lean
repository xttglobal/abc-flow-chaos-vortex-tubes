/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState30
import ABCFlow.Leg4Data.Q0TangentState29
import ABCFlow.Leg4Trace.Q0Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(3205065019401 : ℚ) / 576460752303423488, (7332658039865 : ℚ) / 1152921504606846976⟩, ⟨(-2152635352269 : ℚ) / 1152921504606846976, (-1689331285601 : ℚ) / 1152921504606846976⟩, ⟨(2629710768263 : ℚ) / 576460752303423488, (1464791064109 : ℚ) / 288230376151711744⟩], ![⟨(-1408389262615 : ℚ) / 576460752303423488, (4691705579617 : ℚ) / 1152921504606846976⟩, ⟨(-744173833700233 : ℚ) / 1152921504606846976, (-362990358312219 : ℚ) / 576460752303423488⟩, ⟨(-86151623238521 : ℚ) / 144115188075855872, (-675019673717849 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg4Trace.Q0.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState61
import ABCFlow.Leg6Data.Q2TangentState60
import ABCFlow.Leg6Trace.Q2Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(-87723464622807 : ℚ) / 1152921504606846976, (-74915716331075 : ℚ) / 1152921504606846976⟩, ⟨(-59848534735969 : ℚ) / 576460752303423488, (-53283346166647 : ℚ) / 576460752303423488⟩, ⟨(5323929059689 : ℚ) / 72057594037927936, (95110447536301 : ℚ) / 1152921504606846976⟩], ![⟨(-733532652300653 : ℚ) / 1152921504606846976, (-304458701177497 : ℚ) / 576460752303423488⟩, ⟨(-1173580486720353 : ℚ) / 1152921504606846976, (-1034437507674309 : ℚ) / 1152921504606846976⟩, ⟨(936175418547597 : ℚ) / 1152921504606846976, (31852152661091 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg6Trace.Q2.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

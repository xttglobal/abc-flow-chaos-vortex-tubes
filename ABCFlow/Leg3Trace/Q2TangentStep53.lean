/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState54
import ABCFlow.Leg3Data.Q2TangentState53
import ABCFlow.Leg3Trace.Q2Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(125574304412079 : ℚ) / 576460752303423488, (145900872491563 : ℚ) / 576460752303423488⟩, ⟨(-238598087379051 : ℚ) / 1152921504606846976, (-6292463459991 : ℚ) / 36028797018963968⟩, ⟨(23480997347001 : ℚ) / 144115188075855872, (220107385298759 : ℚ) / 1152921504606846976⟩], ![⟨(1539864737861319 : ℚ) / 1152921504606846976, (28119926350085 : ℚ) / 18014398509481984⟩, ⟨(-963363678063701 : ℚ) / 576460752303423488, (-1699371276896377 : ℚ) / 1152921504606846976⟩, ⟨(918582599600113 : ℚ) / 1152921504606846976, (145805560374167 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg3Trace.Q2.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

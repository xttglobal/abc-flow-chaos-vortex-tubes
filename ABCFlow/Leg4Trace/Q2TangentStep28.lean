/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState29
import ABCFlow.Leg4Data.Q2TangentState28
import ABCFlow.Leg4Trace.Q2Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(5613200664203 : ℚ) / 1152921504606846976, (6408571659421 : ℚ) / 1152921504606846976⟩, ⟨(-844167048715 : ℚ) / 576460752303423488, (-1314861053675 : ℚ) / 1152921504606846976⟩, ⟨(4732700290393 : ℚ) / 1152921504606846976, (5258328797505 : ℚ) / 1152921504606846976⟩], ![⟨(-4864794441541 : ℚ) / 576460752303423488, (-77794602677 : ℚ) / 36028797018963968⟩, ⟨(-729413665072107 : ℚ) / 1152921504606846976, (-709060800073469 : ℚ) / 1152921504606846976⟩, ⟨(-339517703464611 : ℚ) / 576460752303423488, (-165497254131871 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg4Trace.Q2.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

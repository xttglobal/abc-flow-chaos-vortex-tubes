/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState49
import ABCFlow.Leg6Data.Q2TangentState48
import ABCFlow.Leg6Trace.Q2Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(1241513545121 : ℚ) / 576460752303423488, (1289932020295 : ℚ) / 288230376151711744⟩, ⟨(-14036924954403 : ℚ) / 576460752303423488, (-13060847536701 : ℚ) / 576460752303423488⟩, ⟨(18013467141539 : ℚ) / 1152921504606846976, (1273018716721 : ℚ) / 72057594037927936⟩], ![⟨(60851653788971 : ℚ) / 576460752303423488, (71404170449019 : ℚ) / 576460752303423488⟩, ⟨(-104824971169689 : ℚ) / 1152921504606846976, (-29082048391165 : ℚ) / 576460752303423488⟩, ⟨(485181654568975 : ℚ) / 1152921504606846976, (493073315840819 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg6Trace.Q2.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

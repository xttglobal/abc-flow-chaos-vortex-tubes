/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState111
import ABCFlow.Leg6Data.Q2TangentState110
import ABCFlow.Leg6Trace.Q2Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-135236094728513 : ℚ) / 576460752303423488, (-230394952251157 : ℚ) / 1152921504606846976⟩, ⟨(126287585743423 : ℚ) / 1152921504606846976, (80996145856103 : ℚ) / 576460752303423488⟩, ⟨(-224988697209553 : ℚ) / 1152921504606846976, (-98766200216313 : ℚ) / 576460752303423488⟩], ![⟨(488221492745851 : ℚ) / 576460752303423488, (289676937563321 : ℚ) / 288230376151711744⟩, ⟨(-785236440333923 : ℚ) / 576460752303423488, (-1438037475687499 : ℚ) / 1152921504606846976⟩, ⟨(145980837049121 : ℚ) / 1152921504606846976, (5282562986901 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg6Trace.Q2.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

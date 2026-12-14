/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState128
import ABCFlow.Leg6Data.Q1TangentState127
import ABCFlow.Leg6Trace.Q1Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(-834152305912299 : ℚ) / 1152921504606846976, (-374134180887473 : ℚ) / 576460752303423488⟩, ⟨(173906986714261 : ℚ) / 288230376151711744, (773910474043917 : ℚ) / 1152921504606846976⟩, ⟨(-538296624572951 : ℚ) / 1152921504606846976, (-110922019126955 : ℚ) / 288230376151711744⟩], ![⟨(3082348699177799 : ℚ) / 1152921504606846976, (220117720833237 : ℚ) / 72057594037927936⟩, ⟨(-1965089916664259 : ℚ) / 576460752303423488, (-3500998577846301 : ℚ) / 1152921504606846976⟩, ⟨(2541928966024799 : ℚ) / 1152921504606846976, (1469902692844779 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg6Trace.Q1.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

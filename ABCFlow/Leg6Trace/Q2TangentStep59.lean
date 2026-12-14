/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState60
import ABCFlow.Leg6Data.Q2TangentState59
import ABCFlow.Leg6Trace.Q2Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(-18780867841685 : ℚ) / 288230376151711744, (-15733476977777 : ℚ) / 288230376151711744⟩, ⟨(-106806976024697 : ℚ) / 1152921504606846976, (-94143940447513 : ℚ) / 1152921504606846976⟩, ⟨(75624092148947 : ℚ) / 1152921504606846976, (85416628845719 : ℚ) / 1152921504606846976⟩], ![⟨(-76523773198969 : ℚ) / 144115188075855872, (-246926404325301 : ℚ) / 576460752303423488⟩, ⟨(-519063165026991 : ℚ) / 576460752303423488, (-451731273125753 : ℚ) / 576460752303423488⟩, ⟨(857558293715207 : ℚ) / 1152921504606846976, (469842974284227 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg6Trace.Q2.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

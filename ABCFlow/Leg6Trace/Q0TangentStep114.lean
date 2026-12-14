/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState115
import ABCFlow.Leg6Data.Q0TangentState114
import ABCFlow.Leg6Trace.Q0Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(-498233926023157 : ℚ) / 1152921504606846976, (-107045921238891 : ℚ) / 288230376151711744⟩, ⟨(38189194154319 : ℚ) / 144115188075855872, (370696698169549 : ℚ) / 1152921504606846976⟩, ⟨(-194598692093981 : ℚ) / 576460752303423488, (-337500777655411 : ℚ) / 1152921504606846976⟩], ![⟨(462841394774935 : ℚ) / 288230376151711744, (1086608625005255 : ℚ) / 576460752303423488⟩, ⟨(-602549718939213 : ℚ) / 288230376151711744, (-2128266024369733 : ℚ) / 1152921504606846976⟩, ⟨(1045906371332983 : ℚ) / 1152921504606846976, (1358991247322601 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg6Trace.Q0.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

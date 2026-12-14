/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState31
import ABCFlow.Leg4Data.Q3TangentState30
import ABCFlow.Leg4Trace.Q3Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(7323611101683 : ℚ) / 1152921504606846976, (4196737243907 : ℚ) / 576460752303423488⟩, ⟨(-1357046323967 : ℚ) / 576460752303423488, (-2146281440399 : ℚ) / 1152921504606846976⟩, ⟨(731618664915 : ℚ) / 144115188075855872, (3269964722733 : ℚ) / 576460752303423488⟩], ![⟨(2452361852161 : ℚ) / 576460752303423488, (807485084005 : ℚ) / 72057594037927936⟩, ⟨(-189652426108865 : ℚ) / 288230376151711744, (-185641633714421 : ℚ) / 288230376151711744⟩, ⟨(-43592383165259 : ℚ) / 72057594037927936, (-686364734771765 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg4Trace.Q3.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

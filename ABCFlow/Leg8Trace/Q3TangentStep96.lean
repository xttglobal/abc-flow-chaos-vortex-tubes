/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState97
import ABCFlow.Leg8Data.Q3TangentState96
import ABCFlow.Leg8Trace.Q3Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-274190688218223 : ℚ) / 1152921504606846976, (-250474797181063 : ℚ) / 1152921504606846976⟩, ⟨(-1316429784359839 : ℚ) / 1152921504606846976, (-630205885595891 : ℚ) / 576460752303423488⟩, ⟨(-1367529191217923 : ℚ) / 1152921504606846976, (-81604945480883 : ℚ) / 72057594037927936⟩], ![⟨(-890743462795147 : ℚ) / 1152921504606846976, (-205455865835499 : ℚ) / 288230376151711744⟩, ⟨(-562449267016221 : ℚ) / 144115188075855872, (-2144399142311721 : ℚ) / 576460752303423488⟩, ⟨(-4538636393152339 : ℚ) / 1152921504606846976, (-4300405694305259 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg8Trace.Q3.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

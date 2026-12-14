/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState121
import ABCFlow.Leg6Data.Q2TangentState120
import ABCFlow.Leg6Trace.Q2Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(-487194851178783 : ℚ) / 576460752303423488, (-445239113571681 : ℚ) / 576460752303423488⟩, ⟨(761439816736615 : ℚ) / 1152921504606846976, (424504069902611 : ℚ) / 576460752303423488⟩, ⟨(-370837611474299 : ℚ) / 576460752303423488, (-5308745937973 : ℚ) / 9007199254740992⟩], ![⟨(245670602011987 : ℚ) / 72057594037927936, (2161405848388977 : ℚ) / 576460752303423488⟩, ⟨(-2261507129193489 : ℚ) / 576460752303423488, (-4120780651384513 : ℚ) / 1152921504606846976⟩, ⟨(1545816559729955 : ℚ) / 576460752303423488, (868534980802095 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg6Trace.Q2.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

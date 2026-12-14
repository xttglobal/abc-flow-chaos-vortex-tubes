/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState123
import ABCFlow.Leg4Data.Q1TangentState122
import ABCFlow.Leg4Trace.Q1Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(61777263347987 : ℚ) / 288230376151711744, (147285801200601 : ℚ) / 576460752303423488⟩, ⟨(84268245494081 : ℚ) / 1152921504606846976, (35142044459141 : ℚ) / 288230376151711744⟩, ⟨(-394193952521993 : ℚ) / 1152921504606846976, (-351599822189869 : ℚ) / 1152921504606846976⟩], ![⟨(1011332523161719 : ℚ) / 1152921504606846976, (610681256302163 : ℚ) / 576460752303423488⟩, ⟨(108081674908255 : ℚ) / 288230376151711744, (335624798977729 : ℚ) / 576460752303423488⟩, ⟨(-1580846748738975 : ℚ) / 1152921504606846976, (-1370642940185361 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg4Trace.Q1.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

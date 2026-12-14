/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState121
import ABCFlow.Leg2Data.Q3TangentState120
import ABCFlow.Leg2Trace.Q3Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(26134569501983 : ℚ) / 144115188075855872, (62205731911083 : ℚ) / 288230376151711744⟩, ⟨(7184617586473 : ℚ) / 144115188075855872, (52727996043917 : ℚ) / 576460752303423488⟩, ⟨(-336857795720793 : ℚ) / 1152921504606846976, (-302272223852787 : ℚ) / 1152921504606846976⟩], ![⟨(994474275898595 : ℚ) / 1152921504606846976, (1192194180112077 : ℚ) / 1152921504606846976⟩, ⟨(94696298583385 : ℚ) / 288230376151711744, (304749160232691 : ℚ) / 576460752303423488⟩, ⟨(-1546704379563315 : ℚ) / 1152921504606846976, (-676202147801169 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg2Trace.Q3.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

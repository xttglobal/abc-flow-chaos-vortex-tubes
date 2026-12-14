/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState46
import ABCFlow.Leg4Data.Q2TangentState45
import ABCFlow.Leg4Trace.Q2Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(8412869258035 : ℚ) / 144115188075855872, (4930007839111 : ℚ) / 72057594037927936⟩, ⟨(-26898660371139 : ℚ) / 576460752303423488, (-2792491481663 : ℚ) / 72057594037927936⟩, ⟨(11742193683241 : ℚ) / 288230376151711744, (55510664206787 : ℚ) / 1152921504606846976⟩], ![⟨(21207932247665 : ℚ) / 72057594037927936, (100782018966271 : ℚ) / 288230376151711744⟩, ⟨(-851328447928349 : ℚ) / 1152921504606846976, (-411723956303659 : ℚ) / 576460752303423488⟩, ⟨(-293598603403617 : ℚ) / 1152921504606846976, (-54111400344115 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg4Trace.Q2.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

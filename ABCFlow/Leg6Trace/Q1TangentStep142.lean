/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState143
import ABCFlow.Leg6Data.Q1TangentState142
import ABCFlow.Leg6Trace.Q1Step142

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step142 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step142
  inputBox := box142
  outputBox := box143
  tubeBox := ![![⟨(-99040191719295 : ℚ) / 576460752303423488, (-176524745039199 : ℚ) / 1152921504606846976⟩, ⟨(407095425579799 : ℚ) / 1152921504606846976, (451062221473543 : ℚ) / 1152921504606846976⟩, ⟨(457118733629585 : ℚ) / 1152921504606846976, (259773196538781 : ℚ) / 576460752303423488⟩], ![⟨(291448374252075 : ℚ) / 1152921504606846976, (94585058655699 : ℚ) / 288230376151711744⟩, ⟨(-171138488331611 : ℚ) / 144115188075855872, (-1270964644656821 : ℚ) / 1152921504606846976⟩, ⟨(-965491309165665 : ℚ) / 1152921504606846976, (-386381642999711 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step142_accepted : step142.check = true := by
  apply step142.check_of_parts ABCFlow.Leg6Trace.Q1.step142_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

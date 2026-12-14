/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState23
import ABCFlow.Leg6Data.Q3TangentState22
import ABCFlow.Leg6Trace.Q3Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(-15503473878467 : ℚ) / 1152921504606846976, (-14099238530445 : ℚ) / 1152921504606846976⟩, ⟨(-15315127884905 : ℚ) / 576460752303423488, (-7161551683795 : ℚ) / 288230376151711744⟩, ⟨(-1081214636671 : ℚ) / 144115188075855872, (-1697809947169 : ℚ) / 288230376151711744⟩], ![⟨(-249935091477179 : ℚ) / 1152921504606846976, (-228368695782231 : ℚ) / 1152921504606846976⟩, ⟨(544265193489295 : ℚ) / 1152921504606846976, (622740656456673 : ℚ) / 1152921504606846976⟩, ⟨(357557900774823 : ℚ) / 576460752303423488, (807198799855813 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg6Trace.Q3.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

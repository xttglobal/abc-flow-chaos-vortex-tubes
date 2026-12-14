/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState64
import ABCFlow.Leg7Data.Q1TangentState63
import ABCFlow.Leg7Trace.Q1Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(387665071648297 : ℚ) / 576460752303423488, (395553717610635 : ℚ) / 576460752303423488⟩, ⟨(-743749505312235 : ℚ) / 1152921504606846976, (-179989895158091 : ℚ) / 288230376151711744⟩, ⟨(587001121922585 : ℚ) / 1152921504606846976, (603404447305057 : ℚ) / 1152921504606846976⟩], ![⟨(4127261491085521 : ℚ) / 1152921504606846976, (4216540971743345 : ℚ) / 1152921504606846976⟩, ⟨(-4416727280838027 : ℚ) / 1152921504606846976, (-4293826806105951 : ℚ) / 1152921504606846976⟩, ⟨(105465796253571 : ℚ) / 36028797018963968, (3478382946685027 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg7Trace.Q1.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

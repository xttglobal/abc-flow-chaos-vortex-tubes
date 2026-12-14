/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState163
import ABCFlow.Leg6Data.Q1TangentState162
import ABCFlow.Leg6Trace.Q1Step162

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step162 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step162
  inputBox := box162
  outputBox := box163
  tubeBox := ![![⟨(267246642109399 : ℚ) / 1152921504606846976, (78963802742405 : ℚ) / 288230376151711744⟩, ⟨(345533573076755 : ℚ) / 288230376151711744, (1556630253297729 : ℚ) / 1152921504606846976⟩, ⟨(1485418084452433 : ℚ) / 1152921504606846976, (1663997158245733 : ℚ) / 1152921504606846976⟩], ![⟨(-603375084431125 : ℚ) / 1152921504606846976, (-112502936884501 : ℚ) / 288230376151711744⟩, ⟨(-1969135958358061 : ℚ) / 576460752303423488, (-3455024092334425 : ℚ) / 1152921504606846976⟩, ⟨(-989025176268505 : ℚ) / 288230376151711744, (-3467844018656243 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step162_accepted : step162.check = true := by
  apply step162.check_of_parts ABCFlow.Leg6Trace.Q1.step162_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

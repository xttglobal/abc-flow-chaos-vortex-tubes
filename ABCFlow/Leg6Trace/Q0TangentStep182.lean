/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState183
import ABCFlow.Leg6Data.Q0TangentState182
import ABCFlow.Leg6Trace.Q0Step182

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step182 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step182
  inputBox := box182
  outputBox := box183
  tubeBox := ![![⟨(-435782916328939 : ℚ) / 1152921504606846976, (-350852342712439 : ℚ) / 1152921504606846976⟩, ⟨(-12638691430107 : ℚ) / 72057594037927936, (-6956424408223 : ℚ) / 72057594037927936⟩, ⟨(481344645956469 : ℚ) / 1152921504606846976, (560358759695939 : ℚ) / 1152921504606846976⟩], ![⟨(569504177904019 : ℚ) / 576460752303423488, (1455147807180265 : ℚ) / 1152921504606846976⟩, ⟨(455152622255603 : ℚ) / 1152921504606846976, (777435218693645 : ℚ) / 1152921504606846976⟩, ⟨(-1722338736306863 : ℚ) / 1152921504606846976, (-1391383561396459 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step182_accepted : step182.check = true := by
  apply step182.check_of_parts ABCFlow.Leg6Trace.Q0.step182_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0

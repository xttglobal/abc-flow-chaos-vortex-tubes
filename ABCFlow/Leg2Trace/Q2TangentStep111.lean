/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState112
import ABCFlow.Leg2Data.Q2TangentState111
import ABCFlow.Leg2Trace.Q2Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(31850693223769 : ℚ) / 1152921504606846976, (49075197365623 : ℚ) / 1152921504606846976⟩, ⟨(-4024248074987 : ℚ) / 18014398509481984, (-107523554499167 : ℚ) / 576460752303423488⟩, ⟨(-326762265751899 : ℚ) / 1152921504606846976, (-73158031421191 : ℚ) / 288230376151711744⟩], ![⟨(234704187788479 : ℚ) / 1152921504606846976, (76000085535699 : ℚ) / 288230376151711744⟩, ⟨(-995345883559815 : ℚ) / 1152921504606846976, (-815620226965977 : ℚ) / 1152921504606846976⟩, ⟨(-1269776324603151 : ℚ) / 1152921504606846976, (-1140720899568267 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg2Trace.Q2.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

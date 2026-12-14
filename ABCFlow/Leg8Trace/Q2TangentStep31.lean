/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState32
import ABCFlow.Leg8Data.Q2TangentState31
import ABCFlow.Leg8Trace.Q2Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(10901603744891 : ℚ) / 1152921504606846976, (12515141342865 : ℚ) / 1152921504606846976⟩, ⟨(-1098916449483 : ℚ) / 288230376151711744, (-3499060952425 : ℚ) / 1152921504606846976⟩, ⟨(2125543954161 : ℚ) / 288230376151711744, (9527298698223 : ℚ) / 1152921504606846976⟩], ![⟨(21780789902285 : ℚ) / 1152921504606846976, (15946573471959 : ℚ) / 576460752303423488⟩, ⟨(-779386875799819 : ℚ) / 1152921504606846976, (-764550461811797 : ℚ) / 1152921504606846976⟩, ⟨(-349525691109203 : ℚ) / 576460752303423488, (-691791347294591 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg8Trace.Q2.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState79
import ABCFlow.Leg4Data.Q2TangentState78
import ABCFlow.Leg4Trace.Q2Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(156154800459063 : ℚ) / 1152921504606846976, (172306685850419 : ℚ) / 1152921504606846976⟩, ⟨(-206523263414975 : ℚ) / 1152921504606846976, (-201039857193749 : ℚ) / 1152921504606846976⟩, ⟨(-145019531996257 : ℚ) / 1152921504606846976, (-27927478377291 : ℚ) / 288230376151711744⟩], ![⟨(583411425715363 : ℚ) / 1152921504606846976, (682289891533741 : ℚ) / 1152921504606846976⟩, ⟨(-504263439057675 : ℚ) / 576460752303423488, (-58667489819545 : ℚ) / 72057594037927936⟩, ⟨(-250743078644847 : ℚ) / 1152921504606846976, (-6147232903491 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg4Trace.Q2.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

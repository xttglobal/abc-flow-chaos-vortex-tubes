/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState121
import ABCFlow.N0ReturnData.Q3TangentState120
import ABCFlow.N0ReturnTrace.Q3Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(224497145991305 : ℚ) / 1152921504606846976, (133752769319021 : ℚ) / 576460752303423488⟩, ⟨(61967198501349 : ℚ) / 1152921504606846976, (56874452077813 : ℚ) / 576460752303423488⟩, ⟨(-361888135443947 : ℚ) / 1152921504606846976, (-162151574001203 : ℚ) / 576460752303423488⟩], ![⟨(249000493736459 : ℚ) / 288230376151711744, (1195860794467809 : ℚ) / 1152921504606846976⟩, ⟨(380383609209845 : ℚ) / 1152921504606846976, (612930361404405 : ℚ) / 1152921504606846976⟩, ⟨(-775245295847991 : ℚ) / 576460752303423488, (-1353565315080081 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.N0ReturnTrace.Q3.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

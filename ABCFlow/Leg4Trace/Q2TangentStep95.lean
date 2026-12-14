/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState96
import ABCFlow.Leg4Data.Q2TangentState95
import ABCFlow.Leg4Trace.Q2Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-3002352219301 : ℚ) / 18014398509481984, (-157488628953611 : ℚ) / 1152921504606846976⟩, ⟨(-139820953105559 : ℚ) / 144115188075855872, (-509151900764181 : ℚ) / 576460752303423488⟩, ⟨(-1148938222561177 : ℚ) / 1152921504606846976, (-1050203598013777 : ℚ) / 1152921504606846976⟩], ![⟨(-167557145281689 : ℚ) / 288230376151711744, (-558726269063253 : ℚ) / 1152921504606846976⟩, ⟨(-974764490695427 : ℚ) / 288230376151711744, (-1766212282681303 : ℚ) / 576460752303423488⟩, ⟨(-3873047605122651 : ℚ) / 1152921504606846976, (-3503161623349489 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg4Trace.Q2.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

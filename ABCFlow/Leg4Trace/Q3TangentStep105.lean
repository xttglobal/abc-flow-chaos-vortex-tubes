/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState106
import ABCFlow.Leg4Data.Q3TangentState105
import ABCFlow.Leg4Trace.Q3Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-141225217904611 : ℚ) / 1152921504606846976, (-6941692175707 : ℚ) / 72057594037927936⟩, ⟨(-400690731873881 : ℚ) / 576460752303423488, (-699699128100275 : ℚ) / 1152921504606846976⟩, ⟨(-432178702997651 : ℚ) / 576460752303423488, (-760546041879937 : ℚ) / 1152921504606846976⟩], ![⟨(-99880411626435 : ℚ) / 288230376151711744, (-285083142608311 : ℚ) / 1152921504606846976⟩, ⟨(-2810686773401609 : ℚ) / 1152921504606846976, (-2438742370588591 : ℚ) / 1152921504606846976⟩, ⟨(-368461565161221 : ℚ) / 144115188075855872, (-1286811489230077 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg4Trace.Q3.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

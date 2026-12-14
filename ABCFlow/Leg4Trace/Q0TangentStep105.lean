/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState106
import ABCFlow.Leg4Data.Q0TangentState105
import ABCFlow.Leg4Trace.Q0Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-140115841898489 : ℚ) / 1152921504606846976, (-55038430162285 : ℚ) / 576460752303423488⟩, ⟨(-796752173943343 : ℚ) / 1152921504606846976, (-347757629766105 : ℚ) / 576460752303423488⟩, ⟨(-53720991177253 : ℚ) / 72057594037927936, (-756149062328371 : ℚ) / 1152921504606846976⟩], ![⟨(-194256607104831 : ℚ) / 576460752303423488, (-276082453690567 : ℚ) / 1152921504606846976⟩, ⟨(-2752655257338305 : ℚ) / 1152921504606846976, (-596940504536785 : ℚ) / 288230376151711744⟩, ⟨(-2886198039579161 : ℚ) / 1152921504606846976, (-1259620785597365 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg4Trace.Q0.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

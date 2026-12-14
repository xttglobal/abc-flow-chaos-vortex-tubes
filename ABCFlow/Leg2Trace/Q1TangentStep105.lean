/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState106
import ABCFlow.Leg2Data.Q1TangentState105
import ABCFlow.Leg2Trace.Q1Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-87366855213707 : ℚ) / 1152921504606846976, (-60272808918855 : ℚ) / 1152921504606846976⟩, ⟨(-72203081733193 : ℚ) / 144115188075855872, (-248782603795849 : ℚ) / 576460752303423488⟩, ⟨(-632182985534289 : ℚ) / 1152921504606846976, (-548782120362287 : ℚ) / 1152921504606846976⟩], ![⟨(-56022747863375 : ℚ) / 288230376151711744, (-57218718738349 : ℚ) / 576460752303423488⟩, ⟨(-2248130133271883 : ℚ) / 1152921504606846976, (-1927542844345187 : ℚ) / 1152921504606846976⟩, ⟨(-2378322841884041 : ℚ) / 1152921504606846976, (-2053388701280639 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg2Trace.Q1.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1

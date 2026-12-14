/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState106
import ABCFlow.Leg3Data.Q3TangentState105
import ABCFlow.Leg3Trace.Q3Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-43394053596509 : ℚ) / 576460752303423488, (-60884300707141 : ℚ) / 1152921504606846976⟩, ⟨(-562095302345799 : ℚ) / 1152921504606846976, (-242338217193427 : ℚ) / 576460752303423488⟩, ⟨(-614309526447533 : ℚ) / 1152921504606846976, (-533743002765287 : ℚ) / 1152921504606846976⟩], ![⟨(-3805623953009 : ℚ) / 18014398509481984, (-33037947530819 : ℚ) / 288230376151711744⟩, ⟨(-579721963818119 : ℚ) / 288230376151711744, (-995085848619579 : ℚ) / 576460752303423488⟩, ⟨(-2451430478928453 : ℚ) / 1152921504606846976, (-2118049629896065 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg3Trace.Q3.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

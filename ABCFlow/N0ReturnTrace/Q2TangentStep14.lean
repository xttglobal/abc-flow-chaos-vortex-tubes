/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState15
import ABCFlow.N0ReturnData.Q2TangentState14
import ABCFlow.N0ReturnTrace.Q2Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(1004392291735 : ℚ) / 1152921504606846976, (1218437743885 : ℚ) / 1152921504606846976⟩, ⟨(-776801843795 : ℚ) / 1152921504606846976, (-39751081647 : ℚ) / 72057594037927936⟩, ⟨(816563141293 : ℚ) / 576460752303423488, (1747078059995 : ℚ) / 1152921504606846976⟩], ![⟨(-166011015711677 : ℚ) / 1152921504606846976, (-144393152216131 : ℚ) / 1152921504606846976⟩, ⟨(-377518689825409 : ℚ) / 1152921504606846976, (-350887849953693 : ℚ) / 1152921504606846976⟩, ⟨(-5368062534363 : ℚ) / 18014398509481984, (-157825199416711 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.N0ReturnTrace.Q2.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

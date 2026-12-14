/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState53
import ABCFlow.N0ReturnData.Q2TangentState52
import ABCFlow.N0ReturnTrace.Q2Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(31049220571887 : ℚ) / 144115188075855872, (144799149919521 : ℚ) / 576460752303423488⟩, ⟨(-3630270287013 : ℚ) / 18014398509481984, (-97630655127859 : ℚ) / 576460752303423488⟩, ⟨(183945304714205 : ℚ) / 1152921504606846976, (216399463776439 : ℚ) / 1152921504606846976⟩], ![⟨(1341555981649805 : ℚ) / 1152921504606846976, (786988152749699 : ℚ) / 576460752303423488⟩, ⟨(-1729995089064375 : ℚ) / 1152921504606846976, (-191650978978051 : ℚ) / 144115188075855872⟩, ⟨(720788609320357 : ℚ) / 1152921504606846976, (472174065405647 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.N0ReturnTrace.Q2.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

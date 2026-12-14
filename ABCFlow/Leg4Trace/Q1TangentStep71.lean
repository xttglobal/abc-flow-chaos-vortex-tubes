/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState72
import ABCFlow.Leg4Data.Q1TangentState71
import ABCFlow.Leg4Trace.Q1Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(156739943315521 : ℚ) / 576460752303423488, (22602599119239 : ℚ) / 72057594037927936⟩, ⟨(-354240120377203 : ℚ) / 1152921504606846976, (-77109350820765 : ℚ) / 288230376151711744⟩, ⟨(117911371881449 : ℚ) / 1152921504606846976, (21816322125217 : ℚ) / 144115188075855872⟩], ![⟨(1510694748849757 : ℚ) / 1152921504606846976, (112326674408603 : ℚ) / 72057594037927936⟩, ⟨(-1022104513086051 : ℚ) / 576460752303423488, (-1754270906400239 : ℚ) / 1152921504606846976⟩, ⟨(1007609201353123 : ℚ) / 1152921504606846976, (1303889453425453 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg4Trace.Q1.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

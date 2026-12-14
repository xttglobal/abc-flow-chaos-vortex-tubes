/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState99
import ABCFlow.Leg3Data.Q1TangentState98
import ABCFlow.Leg3Trace.Q1Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-111088134327255 : ℚ) / 576460752303423488, (-13400991297469 : ℚ) / 72057594037927936⟩, ⟨(-65918238626607 : ℚ) / 72057594037927936, (-1007766989429139 : ℚ) / 1152921504606846976⟩, ⟨(-551208167879869 : ℚ) / 576460752303423488, (-530546247878151 : ℚ) / 576460752303423488⟩], ![⟨(-843091318474113 : ℚ) / 1152921504606846976, (-791494451616441 : ℚ) / 1152921504606846976⟩, ⟨(-4285235998671801 : ℚ) / 1152921504606846976, (-2036453901598399 : ℚ) / 576460752303423488⟩, ⟨(-2176157391433561 : ℚ) / 576460752303423488, (-4166828540459727 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg3Trace.Q1.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

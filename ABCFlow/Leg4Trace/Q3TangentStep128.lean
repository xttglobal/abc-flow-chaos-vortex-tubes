/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState129
import ABCFlow.Leg4Data.Q3TangentState128
import ABCFlow.Leg4Trace.Q3Step128

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step128 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step128
  inputBox := box128
  outputBox := box129
  tubeBox := ![![⟨(605103813060043 : ℚ) / 1152921504606846976, (159614020786421 : ℚ) / 288230376151711744⟩, ⟨(468172478825737 : ℚ) / 1152921504606846976, (498895346246439 : ℚ) / 1152921504606846976⟩, ⟨(-90120621712417 : ℚ) / 144115188075855872, (-85900587061057 : ℚ) / 144115188075855872⟩], ![⟨(2478059950595829 : ℚ) / 1152921504606846976, (1328306289077163 : ℚ) / 576460752303423488⟩, ⟨(2002685270469083 : ℚ) / 1152921504606846976, (2162964001998811 : ℚ) / 1152921504606846976⟩, ⟨(-1505737484759747 : ℚ) / 576460752303423488, (-706044258948425 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step128_accepted : step128.check = true := by
  apply step128.check_of_parts ABCFlow.Leg4Trace.Q3.step128_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

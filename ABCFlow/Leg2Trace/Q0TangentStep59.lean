/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState60
import ABCFlow.Leg2Data.Q0TangentState59
import ABCFlow.Leg2Trace.Q0Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(564250987751229 : ℚ) / 1152921504606846976, (307882615258841 : ℚ) / 576460752303423488⟩, ⟨(-4358042770507 : ℚ) / 9007199254740992, (-126087982597995 : ℚ) / 288230376151711744⟩, ⟨(435200996565173 : ℚ) / 1152921504606846976, (476022321417071 : ℚ) / 1152921504606846976⟩], ![⟨(413704087109059 : ℚ) / 144115188075855872, (1811484395051757 : ℚ) / 576460752303423488⟩, ⟨(-1855627376279493 : ℚ) / 576460752303423488, (-3389986306113721 : ℚ) / 1152921504606846976⟩, ⟨(2610449821094635 : ℚ) / 1152921504606846976, (2910510141576975 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg2Trace.Q0.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

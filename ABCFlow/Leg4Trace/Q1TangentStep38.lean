/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState39
import ABCFlow.Leg4Data.Q1TangentState38
import ABCFlow.Leg4Trace.Q1Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(22915155368883 : ℚ) / 1152921504606846976, (26640703068539 : ℚ) / 1152921504606846976⟩, ⟨(-14421233113423 : ℚ) / 1152921504606846976, (-11858336610339 : ℚ) / 1152921504606846976⟩, ⟨(15866408450339 : ℚ) / 1152921504606846976, (2292077400419 : ℚ) / 144115188075855872⟩], ![⟨(24552498686799 : ℚ) / 288230376151711744, (119059412898455 : ℚ) / 1152921504606846976⟩, ⟨(-785205652558915 : ℚ) / 1152921504606846976, (-195736128389765 : ℚ) / 288230376151711744⟩, ⟨(-625117751610019 : ℚ) / 1152921504606846976, (-595291471922771 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg4Trace.Q1.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

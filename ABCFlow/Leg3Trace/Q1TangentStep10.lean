/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState11
import ABCFlow.Leg3Data.Q1TangentState10
import ABCFlow.Leg3Trace.Q1Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(39269350819 : ℚ) / 288230376151711744, (333517155347 : ℚ) / 1152921504606846976⟩, ⟨(-1213071064619 : ℚ) / 1152921504606846976, (-1062274559543 : ℚ) / 1152921504606846976⟩, ⟨(589430681259 : ℚ) / 576460752303423488, (609884988371 : ℚ) / 576460752303423488⟩], ![⟨(-130464590914267 : ℚ) / 576460752303423488, (-29338273084407 : ℚ) / 144115188075855872⟩, ⟨(-67705257917457 : ℚ) / 288230376151711744, (-15001360765747 : ℚ) / 72057594037927936⟩, ⟨(-57865989449739 : ℚ) / 288230376151711744, (-6331583179441 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg3Trace.Q1.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

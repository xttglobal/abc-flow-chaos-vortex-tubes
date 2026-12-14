/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState41
import ABCFlow.Leg4Data.Q2TangentState40
import ABCFlow.Leg4Trace.Q2Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(15485936883063 : ℚ) / 576460752303423488, (18054177776947 : ℚ) / 576460752303423488⟩, ⟨(-21140712651017 : ℚ) / 1152921504606846976, (-8728933956219 : ℚ) / 576460752303423488⟩, ⟨(21245929425963 : ℚ) / 1152921504606846976, (12377023190717 : ℚ) / 576460752303423488⟩], ![⟨(17844015211613 : ℚ) / 144115188075855872, (21401854311377 : ℚ) / 144115188075855872⟩, ⟨(-392509615322075 : ℚ) / 576460752303423488, (-783079202109171 : ℚ) / 1152921504606846976⟩, ⟨(-140341734714121 : ℚ) / 288230376151711744, (-65062773319507 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg4Trace.Q2.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

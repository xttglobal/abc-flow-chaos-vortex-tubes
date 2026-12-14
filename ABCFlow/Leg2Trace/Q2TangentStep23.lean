/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState24
import ABCFlow.Leg2Data.Q2TangentState23
import ABCFlow.Leg2Trace.Q2Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(211815685917 : ℚ) / 72057594037927936, (3840610978305 : ℚ) / 1152921504606846976⟩, ⟨(-132098806691 : ℚ) / 288230376151711744, (-210003762811 : ℚ) / 576460752303423488⟩, ⟨(3289577096857 : ℚ) / 1152921504606846976, (3624838006147 : ℚ) / 1152921504606846976⟩], ![⟨(-43771535360321 : ℚ) / 1152921504606846976, (-8684339637465 : ℚ) / 288230376151711744⟩, ⟨(-621690685339251 : ℚ) / 1152921504606846976, (-297335373985983 : ℚ) / 576460752303423488⟩, ⟨(-145353461776385 : ℚ) / 288230376151711744, (-556033419549059 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg2Trace.Q2.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

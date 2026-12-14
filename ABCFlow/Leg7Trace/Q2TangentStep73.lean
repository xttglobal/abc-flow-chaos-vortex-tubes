/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState74
import ABCFlow.Leg7Data.Q2TangentState73
import ABCFlow.Leg7Trace.Q2Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(287658886264621 : ℚ) / 1152921504606846976, (329353054668113 : ℚ) / 1152921504606846976⟩, ⟨(-81538729434937 : ℚ) / 288230376151711744, (-288548886324775 : ℚ) / 1152921504606846976⟩, ⟨(4239221818943 : ℚ) / 288230376151711744, (9011790833289 : ℚ) / 144115188075855872⟩], ![⟨(641533025258029 : ℚ) / 576460752303423488, (1531006670258973 : ℚ) / 1152921504606846976⟩, ⟨(-1826774554409577 : ℚ) / 1152921504606846976, (-1580965642935595 : ℚ) / 1152921504606846976⟩, ⟨(282151160817493 : ℚ) / 576460752303423488, (842512098159423 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg7Trace.Q2.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

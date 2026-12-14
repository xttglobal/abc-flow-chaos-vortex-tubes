/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState74
import ABCFlow.Leg2Data.Q2TangentState73
import ABCFlow.Leg2Trace.Q2Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(209906873258287 : ℚ) / 1152921504606846976, (238328492506941 : ℚ) / 1152921504606846976⟩, ⟨(-59988026841129 : ℚ) / 288230376151711744, (-215864659503405 : ℚ) / 1152921504606846976⟩, ⟨(-3402956696939 : ℚ) / 144115188075855872, (3401379343869 : ℚ) / 288230376151711744⟩], ![⟨(493671457812245 : ℚ) / 576460752303423488, (1173757343778915 : ℚ) / 1152921504606846976⟩, ⟨(-361223524097893 : ℚ) / 288230376151711744, (-1264460357434601 : ℚ) / 1152921504606846976⟩, ⟨(295222651292657 : ℚ) / 1152921504606846976, (516916016175493 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg2Trace.Q2.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

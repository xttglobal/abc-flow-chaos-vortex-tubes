/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState12
import ABCFlow.Leg3Data.Q2TangentState11
import ABCFlow.Leg3Trace.Q2Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(41567037113 : ℚ) / 144115188075855872, (510462355625 : ℚ) / 1152921504606846976⟩, ⟨(-266797591959 : ℚ) / 288230376151711744, (-916952832685 : ℚ) / 1152921504606846976⟩, ⟨(1219322930483 : ℚ) / 1152921504606846976, (317478068489 : ℚ) / 288230376151711744⟩], ![⟨(-117754982065185 : ℚ) / 576460752303423488, (-52354633083091 : ℚ) / 288230376151711744⟩, ⟨(-74511843254617 : ℚ) / 288230376151711744, (-67299871225919 : ℚ) / 288230376151711744⟩, ⟨(-260050878948803 : ℚ) / 1152921504606846976, (-57812870061177 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg3Trace.Q2.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

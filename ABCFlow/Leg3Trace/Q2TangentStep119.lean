/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState120
import ABCFlow.Leg3Data.Q2TangentState119
import ABCFlow.Leg3Trace.Q2Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(41739414781403 : ℚ) / 288230376151711744, (24832740989551 : ℚ) / 144115188075855872⟩, ⟨(6151940536307 : ℚ) / 576460752303423488, (53209644251571 : ℚ) / 1152921504606846976⟩, ⟨(-36171655209475 : ℚ) / 144115188075855872, (-265027971907577 : ℚ) / 1152921504606846976⟩], ![⟨(836948584202373 : ℚ) / 1152921504606846976, (1000932871299025 : ℚ) / 1152921504606846976⟩, ⟨(172000788737543 : ℚ) / 1152921504606846976, (187914908519231 : ℚ) / 576460752303423488⟩, ⟨(-684208712879817 : ℚ) / 576460752303423488, (-1219047818450837 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg3Trace.Q2.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

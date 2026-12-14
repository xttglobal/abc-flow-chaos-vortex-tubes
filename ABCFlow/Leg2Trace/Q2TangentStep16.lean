/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState17
import ABCFlow.Leg2Data.Q2TangentState16
import ABCFlow.Leg2Trace.Q2Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1340371322739 : ℚ) / 1152921504606846976, (194876288113 : ℚ) / 144115188075855872⟩, ⟨(-63900054179 : ℚ) / 144115188075855872, (-206422183213 : ℚ) / 576460752303423488⟩, ⟨(1751401681175 : ℚ) / 1152921504606846976, (474773955035 : ℚ) / 288230376151711744⟩], ![⟨(-128542986982909 : ℚ) / 1152921504606846976, (-55373199074113 : ℚ) / 576460752303423488⟩, ⟨(-215666324165905 : ℚ) / 576460752303423488, (-404233212646199 : ℚ) / 1152921504606846976⟩, ⟨(-49772290958135 : ℚ) / 144115188075855872, (-92670428033411 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg2Trace.Q2.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

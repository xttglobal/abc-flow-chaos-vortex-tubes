/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState118
import ABCFlow.Leg2Data.Q0TangentState117
import ABCFlow.Leg2Trace.Q0Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(16436240818553 : ℚ) / 144115188075855872, (78592454990731 : ℚ) / 576460752303423488⟩, ⟨(-52896993903377 : ℚ) / 1152921504606846976, (-7439881637285 : ℚ) / 576460752303423488⟩, ⟨(-269327944038661 : ℚ) / 1152921504606846976, (-32064373841523 : ℚ) / 144115188075855872⟩], ![⟨(319290480714823 : ℚ) / 576460752303423488, (762040241453615 : ℚ) / 1152921504606846976⟩, ⟨(-122753561810697 : ℚ) / 1152921504606846976, (13556771451851 : ℚ) / 288230376151711744⟩, ⟨(-583746037430015 : ℚ) / 576460752303423488, (-67504669335677 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg2Trace.Q0.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

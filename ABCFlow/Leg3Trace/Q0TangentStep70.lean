/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState71
import ABCFlow.Leg3Data.Q0TangentState70
import ABCFlow.Leg3Trace.Q0Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(278706566006887 : ℚ) / 1152921504606846976, (80157110571627 : ℚ) / 288230376151711744⟩, ⟨(-311960280797065 : ℚ) / 1152921504606846976, (-4253603509805 : ℚ) / 18014398509481984⟩, ⟨(92254021362285 : ℚ) / 1152921504606846976, (142058577718143 : ℚ) / 1152921504606846976⟩], ![⟨(190244808109167 : ℚ) / 144115188075855872, (903635419204779 : ℚ) / 576460752303423488⟩, ⟨(-2068215279417723 : ℚ) / 1152921504606846976, (-889937122163157 : ℚ) / 576460752303423488⟩, ⟨(963514456889029 : ℚ) / 1152921504606846976, (629861945874283 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg3Trace.Q0.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState124
import ABCFlow.Leg4Data.Q0TangentState123
import ABCFlow.Leg4Trace.Q0Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(288803227439915 : ℚ) / 1152921504606846976, (171939866750461 : ℚ) / 576460752303423488⟩, ⟨(135427126330653 : ℚ) / 1152921504606846976, (197710154551977 : ℚ) / 1152921504606846976⟩, ⟨(-219394855292521 : ℚ) / 576460752303423488, (-24163061257585 : ℚ) / 72057594037927936⟩], ![⟨(1172787552292411 : ℚ) / 1152921504606846976, (354059541292403 : ℚ) / 288230376151711744⟩, ⟨(317505715072145 : ℚ) / 576460752303423488, (450748897381493 : ℚ) / 576460752303423488⟩, ⟨(-1769007272768017 : ℚ) / 1152921504606846976, (-189701181145611 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg4Trace.Q0.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState125
import ABCFlow.Leg4Data.Q3TangentState124
import ABCFlow.Leg4Trace.Q3Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(84137689225703 : ℚ) / 288230376151711744, (50019753744153 : ℚ) / 144115188075855872⟩, ⟨(95092370097183 : ℚ) / 576460752303423488, (129579625035641 : ℚ) / 576460752303423488⟩, ⟨(-61495425465363 : ℚ) / 144115188075855872, (-429832996659299 : ℚ) / 1152921504606846976⟩], ![⟨(345238664673215 : ℚ) / 288230376151711744, (833199362889491 : ℚ) / 576460752303423488⟩, ⟨(864415291030903 : ℚ) / 1152921504606846976, (1166167463528203 : ℚ) / 1152921504606846976⟩, ⟨(-63241233227715 : ℚ) / 36028797018963968, (-215621805134585 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg4Trace.Q3.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

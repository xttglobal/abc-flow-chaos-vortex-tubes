/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState53
import ABCFlow.Leg4Data.Q2TangentState52
import ABCFlow.Leg4Trace.Q2Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(204800758781365 : ℚ) / 1152921504606846976, (239693143688431 : ℚ) / 1152921504606846976⟩, ⟨(-191115095605277 : ℚ) / 1152921504606846976, (-10004968722877 : ℚ) / 72057594037927936⟩, ⟨(76522957656391 : ℚ) / 576460752303423488, (90452640737783 : ℚ) / 576460752303423488⟩], ![⟨(543753081650809 : ℚ) / 576460752303423488, (1282148742588369 : ℚ) / 1152921504606846976⟩, ⟨(-735164566189927 : ℚ) / 576460752303423488, (-1311318966421743 : ℚ) / 1152921504606846976⟩, ⟨(520842677091797 : ℚ) / 1152921504606846976, (713211566895217 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg4Trace.Q2.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

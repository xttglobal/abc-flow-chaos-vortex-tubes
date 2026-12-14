/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState17
import ABCFlow.Leg4Data.Q3TangentState16
import ABCFlow.Leg4Trace.Q3Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(586342841741 : ℚ) / 576460752303423488, (1364318780075 : ℚ) / 1152921504606846976⟩, ⟨(-28269595837 : ℚ) / 72057594037927936, (-366608566959 : ℚ) / 1152921504606846976⟩, ⟨(1528499751919 : ℚ) / 1152921504606846976, (828789623707 : ℚ) / 576460752303423488⟩], ![⟨(-16199167233685 : ℚ) / 144115188075855872, (-111969508351033 : ℚ) / 1152921504606846976⟩, ⟨(-215579356003775 : ℚ) / 576460752303423488, (-403993597357311 : ℚ) / 1152921504606846976⟩, ⟨(-99956066981413 : ℚ) / 288230376151711744, (-186105087855517 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg4Trace.Q3.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState113
import ABCFlow.Leg3Data.Q1TangentState112
import ABCFlow.Leg3Trace.Q1Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(21560963697257 : ℚ) / 576460752303423488, (29534515301635 : ℚ) / 576460752303423488⟩, ⟨(-106976176742811 : ℚ) / 576460752303423488, (-176160658213747 : ℚ) / 1152921504606846976⟩, ⟨(-289499095103591 : ℚ) / 1152921504606846976, (-131274551165239 : ℚ) / 576460752303423488⟩], ![⟨(284707819813557 : ℚ) / 1152921504606846976, (44216740309459 : ℚ) / 144115188075855872⟩, ⟨(-858790314869317 : ℚ) / 1152921504606846976, (-10766966370293 : ℚ) / 18014398509481984⟩, ⟨(-37184048988951 : ℚ) / 36028797018963968, (-542094440984999 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg3Trace.Q1.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

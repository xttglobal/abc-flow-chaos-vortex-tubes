/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState114
import ABCFlow.Leg6Data.Q3TangentState113
import ABCFlow.Leg6Trace.Q3Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(-53552585781025 : ℚ) / 144115188075855872, (-183352029257413 : ℚ) / 576460752303423488⟩, ⟨(248873051319257 : ℚ) / 1152921504606846976, (305481075871501 : ℚ) / 1152921504606846976⟩, ⟨(-337842667280307 : ℚ) / 1152921504606846976, (-292922704893603 : ℚ) / 1152921504606846976⟩], ![⟨(793021343537323 : ℚ) / 576460752303423488, (467561731662275 : ℚ) / 288230376151711744⟩, ⟨(-1072971983610615 : ℚ) / 576460752303423488, (-1906270787935503 : ℚ) / 1152921504606846976⟩, ⟨(388162617263621 : ℚ) / 576460752303423488, (66042701222235 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg6Trace.Q3.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

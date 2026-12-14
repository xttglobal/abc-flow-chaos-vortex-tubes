/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState145
import ABCFlow.Leg6Data.Q2TangentState144
import ABCFlow.Leg6Trace.Q2Step144

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step144 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step144
  inputBox := box144
  outputBox := box145
  tubeBox := ![![⟨(-157633842401975 : ℚ) / 1152921504606846976, (-32844015881441 : ℚ) / 288230376151711744⟩, ⟨(498749657882441 : ℚ) / 1152921504606846976, (564029478694579 : ℚ) / 1152921504606846976⟩, ⟨(72532321235197 : ℚ) / 144115188075855872, (654640681564641 : ℚ) / 1152921504606846976⟩], ![⟨(154523440808245 : ℚ) / 1152921504606846976, (239359581282231 : ℚ) / 1152921504606846976⟩, ⟨(-1608845893635103 : ℚ) / 1152921504606846976, (-180725087846305 : ℚ) / 144115188075855872⟩, ⟨(-667211098896437 : ℚ) / 576460752303423488, (-1112217229714149 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step144_accepted : step144.check = true := by
  apply step144.check_of_parts ABCFlow.Leg6Trace.Q2.step144_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

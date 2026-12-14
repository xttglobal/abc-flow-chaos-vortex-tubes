/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState67
import ABCFlow.Leg4Data.Q2TangentState66
import ABCFlow.Leg4Trace.Q2Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(70414054537653 : ℚ) / 144115188075855872, (19288344653139 : ℚ) / 36028797018963968⟩, ⟨(-296170269221365 : ℚ) / 576460752303423488, (-543511057521737 : ℚ) / 1152921504606846976⟩, ⟨(402009959724255 : ℚ) / 1152921504606846976, (458489059281827 : ℚ) / 1152921504606846976⟩], ![⟨(743970056601453 : ℚ) / 288230376151711744, (3301391260615219 : ℚ) / 1152921504606846976⟩, ⟨(-881878885193429 : ℚ) / 288230376151711744, (-1608435594953491 : ℚ) / 576460752303423488⟩, ⟨(620301133359573 : ℚ) / 288230376151711744, (2776621919221771 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg4Trace.Q2.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

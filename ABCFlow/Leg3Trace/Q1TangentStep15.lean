/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState16
import ABCFlow.Leg3Data.Q1TangentState15
import ABCFlow.Leg3Trace.Q1Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(1055184691661 : ℚ) / 1152921504606846976, (1247932421251 : ℚ) / 1152921504606846976⟩, ⟨(-566735706163 : ℚ) / 1152921504606846976, (-459439810029 : ℚ) / 1152921504606846976⟩, ⟨(2954555529 : ℚ) / 2251799813685248, (407613385175 : ℚ) / 288230376151711744⟩], ![⟨(-73236146660877 : ℚ) / 576460752303423488, (-126801565060545 : ℚ) / 1152921504606846976⟩, ⟨(-404221799995279 : ℚ) / 1152921504606846976, (-377403880048651 : ℚ) / 1152921504606846976⟩, ⟨(-370969060081095 : ℚ) / 1152921504606846976, (-85826010315267 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg3Trace.Q1.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

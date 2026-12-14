/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState44
import ABCFlow.Leg3Data.Q2TangentState43
import ABCFlow.Leg3Trace.Q2Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(52179786991197 : ℚ) / 1152921504606846976, (30517406243493 : ℚ) / 576460752303423488⟩, ⟨(-9870630603177 : ℚ) / 288230376151711744, (-16366056450437 : ℚ) / 576460752303423488⟩, ⟨(17922011023101 : ℚ) / 576460752303423488, (42146985872029 : ℚ) / 1152921504606846976⟩], ![⟨(148174348368629 : ℚ) / 576460752303423488, (175999704040743 : ℚ) / 576460752303423488⟩, ⟨(-427219379160427 : ℚ) / 576460752303423488, (-208358885049491 : ℚ) / 288230376151711744⟩, ⟨(-381813761379755 : ℚ) / 1152921504606846976, (-313955381331093 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg3Trace.Q2.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

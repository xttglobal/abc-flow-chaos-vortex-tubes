/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState106
import ABCFlow.Leg8Data.Q2TangentState105
import ABCFlow.Leg8Trace.Q2Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-51825256671057 : ℚ) / 576460752303423488, (-72041765134855 : ℚ) / 1152921504606846976⟩, ⟨(-84365915215467 : ℚ) / 144115188075855872, (-145308149442887 : ℚ) / 288230376151711744⟩, ⟨(-92253889524827 : ℚ) / 144115188075855872, (-640415525752597 : ℚ) / 1152921504606846976⟩], ![⟨(-119016507160481 : ℚ) / 576460752303423488, (-124901622258879 : ℚ) / 1152921504606846976⟩, ⟨(-1157641201417745 : ℚ) / 576460752303423488, (-992183183804159 : ℚ) / 576460752303423488⟩, ⟨(-2446882465213631 : ℚ) / 1152921504606846976, (-263890899274613 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg8Trace.Q2.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

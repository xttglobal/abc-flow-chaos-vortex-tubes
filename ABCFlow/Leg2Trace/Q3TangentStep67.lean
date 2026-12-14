/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState68
import ABCFlow.Leg2Data.Q3TangentState67
import ABCFlow.Leg2Trace.Q3Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(421447047606911 : ℚ) / 1152921504606846976, (237536163451521 : ℚ) / 576460752303423488⟩, ⟨(-457447290965117 : ℚ) / 1152921504606846976, (-203646208861223 : ℚ) / 576460752303423488⟩, ⟨(247250241593305 : ℚ) / 1152921504606846976, (152783734793753 : ℚ) / 576460752303423488⟩], ![⟨(2348588507880805 : ℚ) / 1152921504606846976, (168589054840293 : ℚ) / 72057594037927936⟩, ⟨(-2958043917829203 : ℚ) / 1152921504606846976, (-2614959248177805 : ℚ) / 1152921504606846976⟩, ⟨(906983269607765 : ℚ) / 576460752303423488, (2148506184285845 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg2Trace.Q3.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

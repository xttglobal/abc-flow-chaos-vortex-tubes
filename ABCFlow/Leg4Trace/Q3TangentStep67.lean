/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState68
import ABCFlow.Leg4Data.Q3TangentState67
import ABCFlow.Leg4Trace.Q3Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(510111757833737 : ℚ) / 1152921504606846976, (568139715045109 : ℚ) / 1152921504606846976⟩, ⟨(-274131287818681 : ℚ) / 576460752303423488, (-494204097418099 : ℚ) / 1152921504606846976⟩, ⟨(172336017737089 : ℚ) / 576460752303423488, (203183403446953 : ℚ) / 576460752303423488⟩], ![⟨(2673294764780015 : ℚ) / 1152921504606846976, (3021944475099941 : ℚ) / 1152921504606846976⟩, ⟨(-1631265778457163 : ℚ) / 576460752303423488, (-1460680353175931 : ℚ) / 576460752303423488⟩, ⟨(1095781257613169 : ℚ) / 576460752303423488, (2518988595713331 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg4Trace.Q3.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState105
import ABCFlow.Leg3Data.Q2TangentState104
import ABCFlow.Leg3Trace.Q2Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-13837468585445 : ℚ) / 144115188075855872, (-83926426414949 : ℚ) / 1152921504606846976⟩, ⟨(-317194098520097 : ℚ) / 576460752303423488, (-68803717139753 : ℚ) / 144115188075855872⟩, ⟨(-344484104825117 : ℚ) / 576460752303423488, (-602059641347047 : ℚ) / 1152921504606846976⟩], ![⟨(-85433365121139 : ℚ) / 288230376151711744, (-56321027659427 : ℚ) / 288230376151711744⟩, ⟨(-2603282472237709 : ℚ) / 1152921504606846976, (-2248874555067645 : ℚ) / 1152921504606846976⟩, ⟨(-683960611116707 : ℚ) / 288230376151711744, (-1188226895658143 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg3Trace.Q2.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

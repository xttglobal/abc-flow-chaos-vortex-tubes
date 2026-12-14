/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState93
import ABCFlow.Leg4Data.Q1TangentState92
import ABCFlow.Leg4Trace.Q1Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-46752739945545 : ℚ) / 576460752303423488, (-59900219848761 : ℚ) / 1152921504606846976⟩, ⟨(-417245605791899 : ℚ) / 576460752303423488, (-369006623745139 : ℚ) / 576460752303423488⟩, ⟨(-869555616324535 : ℚ) / 1152921504606846976, (-777540205718111 : ℚ) / 1152921504606846976⟩], ![⟨(-90869468971253 : ℚ) / 288230376151711744, (-255402674602869 : ℚ) / 1152921504606846976⟩, ⟨(-1459683520211945 : ℚ) / 576460752303423488, (-2574949432986699 : ℚ) / 1152921504606846976⟩, ⟨(-2884750519461463 : ℚ) / 1152921504606846976, (-1272706766130667 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg4Trace.Q1.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

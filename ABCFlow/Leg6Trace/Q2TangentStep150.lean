/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState151
import ABCFlow.Leg6Data.Q2TangentState150
import ABCFlow.Leg6Trace.Q2Step150

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step150 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step150
  inputBox := box150
  outputBox := box151
  tubeBox := ![![⟨(50403148543957 : ℚ) / 1152921504606846976, (52119983404841 : ℚ) / 576460752303423488⟩, ⟨(532663418097891 : ℚ) / 576460752303423488, (304133407222145 : ℚ) / 288230376151711744⟩, ⟨(1147581322800509 : ℚ) / 1152921504606846976, (1291406143098167 : ℚ) / 1152921504606846976⟩], ![⟨(-399112328864459 : ℚ) / 1152921504606846976, (-276688934329983 : ℚ) / 1152921504606846976⟩, ⟨(-786403057907777 : ℚ) / 288230376151711744, (-2736579583014547 : ℚ) / 1152921504606846976⟩, ⟨(-1483794901876327 : ℚ) / 576460752303423488, (-2557864833182911 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step150_accepted : step150.check = true := by
  apply step150.check_of_parts ABCFlow.Leg6Trace.Q2.step150_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

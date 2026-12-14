/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState67
import ABCFlow.Leg7Data.Q3TangentState66
import ABCFlow.Leg7Trace.Q3Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(644959704948953 : ℚ) / 1152921504606846976, (176702515375695 : ℚ) / 288230376151711744⟩, ⟨(-674871865307621 : ℚ) / 1152921504606846976, (-619103051489327 : ℚ) / 1152921504606846976⟩, ⟨(444170150408297 : ℚ) / 1152921504606846976, (254527396670973 : ℚ) / 576460752303423488⟩], ![⟨(842004108405733 : ℚ) / 288230376151711744, (467287125751427 : ℚ) / 144115188075855872⟩, ⟨(-3999950575118591 : ℚ) / 1152921504606846976, (-3648504200199353 : ℚ) / 1152921504606846976⟩, ⟨(2737415976144059 : ℚ) / 1152921504606846976, (1535497304856123 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg7Trace.Q3.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

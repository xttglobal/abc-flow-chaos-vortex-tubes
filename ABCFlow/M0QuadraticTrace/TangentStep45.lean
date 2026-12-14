/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState46
import ABCFlow.M0QuadraticData.TangentState45
import ABCFlow.M0QuadraticTrace.Step45

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step45 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(-83823168756047 : ℚ) / 1152921504606846976, (-71378115138257 : ℚ) / 1152921504606846976⟩, ⟨(46076277357617 : ℚ) / 1152921504606846976, (55421603889599 : ℚ) / 1152921504606846976⟩, ⟨(-61609054708161 : ℚ) / 1152921504606846976, (-12948428570619 : ℚ) / 288230376151711744⟩], ![⟨(384522096368495 : ℚ) / 1152921504606846976, (114822110083695 : ℚ) / 288230376151711744⟩, ⟨(194468406913777 : ℚ) / 1152921504606846976, (142343490755221 : ℚ) / 576460752303423488⟩, ⟨(106442588849671 : ℚ) / 144115188075855872, (443598887930697 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts M0QuadraticTrace.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState76
import ABCFlow.Leg3Data.Q3TangentState75
import ABCFlow.Leg3Trace.Q3Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(166419792594423 : ℚ) / 1152921504606846976, (46530748521937 : ℚ) / 288230376151711744⟩, ⟨(-199290375359681 : ℚ) / 1152921504606846976, (-11637815402577 : ℚ) / 72057594037927936⟩, ⟨(-21072549047781 : ℚ) / 288230376151711744, (-25450273201457 : ℚ) / 576460752303423488⟩], ![⟨(384343785389425 : ℚ) / 576460752303423488, (453119954342759 : ℚ) / 576460752303423488⟩, ⟨(-602659602403257 : ℚ) / 576460752303423488, (-135683324637569 : ℚ) / 144115188075855872⟩, ⟨(-22774806398085 : ℚ) / 1152921504606846976, (160674332075821 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg3Trace.Q3.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

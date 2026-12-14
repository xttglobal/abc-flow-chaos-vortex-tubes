/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState96
import ABCFlow.Leg4Data.Q3TangentState95
import ABCFlow.Leg4Trace.Q3Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-96029251721195 : ℚ) / 576460752303423488, (-39337755457855 : ℚ) / 288230376151711744⟩, ⟨(-559432546248523 : ℚ) / 576460752303423488, (-127307551379717 : ℚ) / 144115188075855872⟩, ⟨(-574620723395671 : ℚ) / 576460752303423488, (-262596473640747 : ℚ) / 288230376151711744⟩], ![⟨(-673418760292945 : ℚ) / 1152921504606846976, (-561153726392981 : ℚ) / 1152921504606846976⟩, ⟨(-1959880321021649 : ℚ) / 576460752303423488, (-3550839745549635 : ℚ) / 1152921504606846976⟩, ⟨(-3894109131334373 : ℚ) / 1152921504606846976, (-3522018863058017 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg4Trace.Q3.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

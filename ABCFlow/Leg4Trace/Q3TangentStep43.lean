/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState44
import ABCFlow.Leg4Data.Q3TangentState43
import ABCFlow.Leg4Trace.Q3Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(24578554437307 : ℚ) / 576460752303423488, (3594374479769 : ℚ) / 72057594037927936⟩, ⟨(-9277495594173 : ℚ) / 288230376151711744, (-30768133328725 : ℚ) / 1152921504606846976⟩, ⟨(4234350102361 : ℚ) / 144115188075855872, (39854563870347 : ℚ) / 1152921504606846976⟩], ![⟨(60525580000057 : ℚ) / 288230376151711744, (288247184152927 : ℚ) / 1152921504606846976⟩, ⟨(-403864327995589 : ℚ) / 576460752303423488, (-99341454401661 : ℚ) / 144115188075855872⟩, ⟨(-421732810030791 : ℚ) / 1152921504606846976, (-361301743959717 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg4Trace.Q3.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

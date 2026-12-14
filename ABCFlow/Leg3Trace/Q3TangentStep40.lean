/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState41
import ABCFlow.Leg3Data.Q3TangentState40
import ABCFlow.Leg3Trace.Q3Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(32858481583903 : ℚ) / 1152921504606846976, (9575861875631 : ℚ) / 288230376151711744⟩, ⟨(-22452430655593 : ℚ) / 1152921504606846976, (-4634440547467 : ℚ) / 288230376151711744⟩, ⟨(2811315580113 : ℚ) / 144115188075855872, (26191403729945 : ℚ) / 1152921504606846976⟩], ![⟨(177086324956463 : ℚ) / 1152921504606846976, (52874031471385 : ℚ) / 288230376151711744⟩, ⟨(-203277425822643 : ℚ) / 288230376151711744, (-403324771220259 : ℚ) / 576460752303423488⟩, ⟨(-134467642860775 : ℚ) / 288230376151711744, (-123143281316433 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg3Trace.Q3.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState3
import ABCFlow.Leg3Trace.Q3TangentStep1
import ABCFlow.Leg3Trace.Q3Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-338205967153 : ℚ) / 576460752303423488, (-323426257483 : ℚ) / 576460752303423488⟩, ⟨(-1726120383219 : ℚ) / 1152921504606846976, (-1645491500587 : ℚ) / 1152921504606846976⟩, ⟨(48536315587 : ℚ) / 144115188075855872, (146293438869 : ℚ) / 288230376151711744⟩], ![⟨(-189455525843855 : ℚ) / 576460752303423488, (-376880418190317 : ℚ) / 1152921504606846976⟩, ⟨(1175065688163 : ℚ) / 36028797018963968, (43092087123799 : ℚ) / 576460752303423488⟩, ⟨(-9820157908863 : ℚ) / 288230376151711744, (-6310175017251 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg3Trace.Q3.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

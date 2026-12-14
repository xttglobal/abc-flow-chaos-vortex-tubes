/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState51
import ABCFlow.Leg7Data.Q3TangentState50
import ABCFlow.Leg7Trace.Q3Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(43247138361031 : ℚ) / 288230376151711744, (101392023836119 : ℚ) / 576460752303423488⟩, ⟨(-152583535288303 : ℚ) / 1152921504606846976, (-127270740680151 : ℚ) / 1152921504606846976⟩, ⟨(62009931892079 : ℚ) / 576460752303423488, (146881420288239 : ℚ) / 1152921504606846976⟩], ![⟨(900359456924703 : ℚ) / 1152921504606846976, (1064013052567663 : ℚ) / 1152921504606846976⟩, ⟨(-1359820514337693 : ℚ) / 1152921504606846976, (-1240195287568727 : ℚ) / 1152921504606846976⟩, ⟨(211541992379489 : ℚ) / 1152921504606846976, (188469376292261 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg7Trace.Q3.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3

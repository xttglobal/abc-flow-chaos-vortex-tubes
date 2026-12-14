/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState53
import ABCFlow.Leg2Data.Q0TangentState52
import ABCFlow.Leg2Trace.Q0Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(115704064385935 : ℚ) / 576460752303423488, (269784532152413 : ℚ) / 1152921504606846976⟩, ⟨(-108260530450387 : ℚ) / 576460752303423488, (-181978708835589 : ℚ) / 1152921504606846976⟩, ⟨(85712095414839 : ℚ) / 576460752303423488, (50414728388977 : ℚ) / 288230376151711744⟩], ![⟨(166710599531863 : ℚ) / 144115188075855872, (782354204526159 : ℚ) / 576460752303423488⟩, ⟨(-1721720396352027 : ℚ) / 1152921504606846976, (-1526083219296719 : ℚ) / 1152921504606846976⟩, ⟨(716548989987131 : ℚ) / 1152921504606846976, (938982696584139 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg2Trace.Q0.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

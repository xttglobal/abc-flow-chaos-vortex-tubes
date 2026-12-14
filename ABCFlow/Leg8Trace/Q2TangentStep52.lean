/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState53
import ABCFlow.Leg8Data.Q2TangentState52
import ABCFlow.Leg8Trace.Q2Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(65673203429433 : ℚ) / 288230376151711744, (306374235404059 : ℚ) / 1152921504606846976⟩, ⟨(-122658672450107 : ℚ) / 576460752303423488, (-206089059880939 : ℚ) / 1152921504606846976⟩, ⟨(194323952966015 : ℚ) / 1152921504606846976, (228706967895651 : ℚ) / 1152921504606846976⟩], ![⟨(1333179787027479 : ℚ) / 1152921504606846976, (1564811615815821 : ℚ) / 1152921504606846976⟩, ⟨(-862610132101057 : ℚ) / 576460752303423488, (-1529832093661321 : ℚ) / 1152921504606846976⟩, ⟨(176714687657023 : ℚ) / 288230376151711744, (116232423622403 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg8Trace.Q2.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

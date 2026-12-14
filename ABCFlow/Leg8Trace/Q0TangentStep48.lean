/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState49
import ABCFlow.Leg8Data.Q0TangentState48
import ABCFlow.Leg8Trace.Q0Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(70042743984443 : ℚ) / 576460752303423488, (20532417383123 : ℚ) / 144115188075855872⟩, ⟨(-60382357580983 : ℚ) / 576460752303423488, (-6286178519961 : ℚ) / 72057594037927936⟩, ⟨(49867075683455 : ℚ) / 576460752303423488, (118093114429289 : ℚ) / 1152921504606846976⟩], ![⟨(691479436207119 : ℚ) / 1152921504606846976, (102251246809419 : ℚ) / 144115188075855872⟩, ⟨(-1131972352765851 : ℚ) / 1152921504606846976, (-130695008390573 : ℚ) / 144115188075855872⟩, ⟨(30429415848519 : ℚ) / 576460752303423488, (192363551499369 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg8Trace.Q0.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

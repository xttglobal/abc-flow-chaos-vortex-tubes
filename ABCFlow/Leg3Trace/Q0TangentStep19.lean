/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState20
import ABCFlow.Leg3Data.Q0TangentState19
import ABCFlow.Leg3Trace.Q0Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1907129383997 : ℚ) / 1152921504606846976, (2169107914413 : ℚ) / 1152921504606846976⟩, ⟨(-310965035273 : ℚ) / 1152921504606846976, (-68295076025 : ℚ) / 288230376151711744⟩, ⟨(1052231896649 : ℚ) / 576460752303423488, (1153229651513 : ℚ) / 576460752303423488⟩], ![⟨(-85261736088803 : ℚ) / 1152921504606846976, (-72330104945413 : ℚ) / 1152921504606846976⟩, ⟨(-513567632485291 : ℚ) / 1152921504606846976, (-485864784724459 : ℚ) / 1152921504606846976⟩, ⟨(-239700031773337 : ℚ) / 576460752303423488, (-56522632860023 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg3Trace.Q0.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

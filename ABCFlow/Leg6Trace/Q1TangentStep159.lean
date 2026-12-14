/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState160
import ABCFlow.Leg6Data.Q1TangentState159
import ABCFlow.Leg6Trace.Q1Step159

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step159 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step159
  inputBox := box159
  outputBox := box160
  tubeBox := ![![⟨(375956533284573 : ℚ) / 1152921504606846976, (398338120396037 : ℚ) / 1152921504606846976⟩, ⟨(1810421175447503 : ℚ) / 1152921504606846976, (60221262198011 : ℚ) / 36028797018963968⟩, ⟨(1913373845170367 : ℚ) / 1152921504606846976, (505669786328581 : ℚ) / 288230376151711744⟩], ![⟨(-883112661591093 : ℚ) / 1152921504606846976, (-48739776823609 : ℚ) / 72057594037927936⟩, ⟨(-1211093205584261 : ℚ) / 288230376151711744, (-4490389366484611 : ℚ) / 1152921504606846976⟩, ⟨(-4812261823217053 : ℚ) / 1152921504606846976, (-2239958397465769 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step159_accepted : step159.check = true := by
  apply step159.check_of_parts ABCFlow.Leg6Trace.Q1.step159_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

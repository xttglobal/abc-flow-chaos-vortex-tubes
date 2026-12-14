/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState53
import ABCFlow.Leg3Data.Q2TangentState52
import ABCFlow.Leg3Trace.Q2Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(53870067131015 : ℚ) / 288230376151711744, (62831864352107 : ℚ) / 288230376151711744⟩, ⟨(-25190580976565 : ℚ) / 144115188075855872, (-169304696903773 : ℚ) / 1152921504606846976⟩, ⟨(159734724177525 : ℚ) / 1152921504606846976, (188010080604991 : ℚ) / 1152921504606846976⟩], ![⟨(1315610608935689 : ℚ) / 1152921504606846976, (1544252115530833 : ℚ) / 1152921504606846976⟩, ⟨(-851616265226791 : ℚ) / 576460752303423488, (-1510249271402625 : ℚ) / 1152921504606846976⟩, ⟨(700863973168209 : ℚ) / 1152921504606846976, (460662287154081 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg3Trace.Q2.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

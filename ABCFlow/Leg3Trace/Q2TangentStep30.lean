/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState31
import ABCFlow.Leg3Data.Q2TangentState30
import ABCFlow.Leg3Trace.Q2Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(1945343552749 : ℚ) / 288230376151711744, (8917597440811 : ℚ) / 1152921504606846976⟩, ⟨(-1438384595603 : ℚ) / 576460752303423488, (-554957083 : ℚ) / 281474976710656⟩, ⟨(3112057151745 : ℚ) / 576460752303423488, (3476275965165 : ℚ) / 576460752303423488⟩], ![⟨(750015351967 : ℚ) / 72057594037927936, (5288270219965 : ℚ) / 288230376151711744⟩, ⟨(-761721773658899 : ℚ) / 1152921504606846976, (-93139003391959 : ℚ) / 144115188075855872⟩, ⟨(-691009563873065 : ℚ) / 1152921504606846976, (-10633330415575 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg3Trace.Q2.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

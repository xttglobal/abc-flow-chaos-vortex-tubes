/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState101
import ABCFlow.Leg8Data.Q3TangentState100
import ABCFlow.Leg8Trace.Q3Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-246298898914865 : ℚ) / 1152921504606846976, (-219663575290153 : ℚ) / 1152921504606846976⟩, ⟨(-288536896869893 : ℚ) / 288230376151711744, (-262792551037789 : ℚ) / 288230376151711744⟩, ⟨(-611975601060703 : ℚ) / 576460752303423488, (-280712298457155 : ℚ) / 288230376151711744⟩], ![⟨(-47103296231809 : ℚ) / 72057594037927936, (-323491376965995 : ℚ) / 576460752303423488⟩, ⟨(-3949417491582089 : ℚ) / 1152921504606846976, (-447489195393613 : ℚ) / 144115188075855872⟩, ⟨(-1017008367257999 : ℚ) / 288230376151711744, (-3709409931313309 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg8Trace.Q3.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

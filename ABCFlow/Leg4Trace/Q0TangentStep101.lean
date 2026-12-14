/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState102
import ABCFlow.Leg4Data.Q0TangentState101
import ABCFlow.Leg4Trace.Q0Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-457817358971 : ℚ) / 2251799813685248, (-107502499600195 : ℚ) / 576460752303423488⟩, ⟨(-1153110854321445 : ℚ) / 1152921504606846976, (-66732062950441 : ℚ) / 72057594037927936⟩, ⟨(-1212292349497211 : ℚ) / 1152921504606846976, (-1130831208214279 : ℚ) / 1152921504606846976⟩], ![⟨(-369673366618029 : ℚ) / 576460752303423488, (-163965278472443 : ℚ) / 288230376151711744⟩, ⟨(-3968735328984709 : ℚ) / 1152921504606846976, (-228157891644959 : ℚ) / 72057594037927936⟩, ⟨(-4067826550292019 : ℚ) / 1152921504606846976, (-941639345428433 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg4Trace.Q0.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

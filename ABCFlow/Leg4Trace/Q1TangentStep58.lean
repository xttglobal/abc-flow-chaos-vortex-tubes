/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState59
import ABCFlow.Leg4Data.Q1TangentState58
import ABCFlow.Leg4Trace.Q1Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(487663363751747 : ℚ) / 1152921504606846976, (547124933758499 : ℚ) / 1152921504606846976⟩, ⟨(-484706335067317 : ℚ) / 1152921504606846976, (-53142544435977 : ℚ) / 144115188075855872⟩, ⟨(191065071388545 : ℚ) / 576460752303423488, (430717567545643 : ℚ) / 1152921504606846976⟩], ![⟨(2633720012292431 : ℚ) / 1152921504606846976, (2968361644202717 : ℚ) / 1152921504606846976⟩, ⟨(-3034666502009501 : ℚ) / 1152921504606846976, (-1352140694354889 : ℚ) / 576460752303423488⟩, ⟨(1010546573336121 : ℚ) / 576460752303423488, (2340471752310419 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg4Trace.Q1.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1

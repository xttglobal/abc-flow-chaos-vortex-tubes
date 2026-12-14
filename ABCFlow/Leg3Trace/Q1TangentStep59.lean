/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState60
import ABCFlow.Leg3Data.Q1TangentState59
import ABCFlow.Leg3Trace.Q1Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(530346643212315 : ℚ) / 1152921504606846976, (144956140525083 : ℚ) / 288230376151711744⟩, ⟨(-524820931268653 : ℚ) / 1152921504606846976, (-29604554277931 : ℚ) / 72057594037927936⟩, ⟨(409838367072879 : ℚ) / 1152921504606846976, (449181645309091 : ℚ) / 1152921504606846976⟩], ![⟨(822002693911291 : ℚ) / 288230376151711744, (1803189670145221 : ℚ) / 576460752303423488⟩, ⟨(-1845645327549437 : ℚ) / 576460752303423488, (-3366228070411977 : ℚ) / 1152921504606846976⟩, ⟨(1296650937570551 : ℚ) / 576460752303423488, (724437167143731 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg3Trace.Q1.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

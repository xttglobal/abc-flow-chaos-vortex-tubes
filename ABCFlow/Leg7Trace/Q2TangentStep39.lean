/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState40
import ABCFlow.Leg7Data.Q2TangentState39
import ABCFlow.Leg7Trace.Q2Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(31348346825567 : ℚ) / 1152921504606846976, (36436768581283 : ℚ) / 1152921504606846976⟩, ⟨(-4978530231589 : ℚ) / 288230376151711744, (-64108271219 : ℚ) / 4503599627370496⟩, ⟨(21408962782337 : ℚ) / 1152921504606846976, (24756888478851 : ℚ) / 1152921504606846976⟩], ![⟨(139888414268501 : ℚ) / 1152921504606846976, (20954248243027 : ℚ) / 144115188075855872⟩, ⟨(-442445196628957 : ℚ) / 576460752303423488, (-880712994991923 : ℚ) / 1152921504606846976⟩, ⟨(-670373743037923 : ℚ) / 1152921504606846976, (-634473707410455 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg7Trace.Q2.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState97
import ABCFlow.Leg3Data.Q1TangentState96
import ABCFlow.Leg3Trace.Q1Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-223858515666933 : ℚ) / 1152921504606846976, (-204132089900947 : ℚ) / 1152921504606846976⟩, ⟨(-540731784788805 : ℚ) / 576460752303423488, (-1034407249519007 : ℚ) / 1152921504606846976⟩, ⟨(-280702053664261 : ℚ) / 288230376151711744, (-267772321105895 : ℚ) / 288230376151711744⟩], ![⟨(-865050377455733 : ℚ) / 1152921504606846976, (-199211212124885 : ℚ) / 288230376151711744⟩, ⟨(-4393683538828885 : ℚ) / 1152921504606846976, (-261495994776445 : ℚ) / 72057594037927936⟩, ⟨(-4429714636487257 : ℚ) / 1152921504606846976, (-524206859546437 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg3Trace.Q1.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1

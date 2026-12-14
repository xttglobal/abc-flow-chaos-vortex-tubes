/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg6Trace.Q2Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-1853 : ℚ) / 576460752303423488, (1853 : ℚ) / 576460752303423488⟩, ⟨(-3977 : ℚ) / 1152921504606846976, (497 : ℚ) / 144115188075855872⟩, ⟨(-3759 : ℚ) / 1152921504606846976, (3759 : ℚ) / 1152921504606846976⟩], ![⟨(-31317 : ℚ) / 1152921504606846976, (15659 : ℚ) / 576460752303423488⟩, ⟨(-16807 : ℚ) / 576460752303423488, (33615 : ℚ) / 1152921504606846976⟩, ⟨(-31767 : ℚ) / 1152921504606846976, (31767 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-3071666742067 : ℚ) / 288230376151711744, (-6134915428539 : ℚ) / 576460752303423488⟩, ⟨(-663548392419 : ℚ) / 576460752303423488, (202117437767 : ℚ) / 1152921504606846976⟩, ⟨(-1178831151 : ℚ) / 288230376151711744, (313318968855 : ℚ) / 1152921504606846976⟩], ![⟨(-231514512033 : ℚ) / 1152921504606846976, (761137895459 : ℚ) / 576460752303423488⟩, ⟨(103663345038799 : ℚ) / 1152921504606846976, (104020280293429 : ℚ) / 1152921504606846976⟩, ⟨(-10182497829 : ℚ) / 576460752303423488, (12942524113937 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg6Trace.Q2.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2

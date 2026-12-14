/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Trace.Q2TangentStep0
import ABCFlow.Leg8Trace.Q2Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-13461 : ℚ) / 1152921504606846976, (13461 : ℚ) / 1152921504606846976⟩, ⟨(-6659 : ℚ) / 576460752303423488, (6659 : ℚ) / 576460752303423488⟩, ⟨(-1473 : ℚ) / 144115188075855872, (11783 : ℚ) / 1152921504606846976⟩], ![⟨(-695409 : ℚ) / 288230376151711744, (1390819 : ℚ) / 576460752303423488⟩, ⟨(-2756209 : ℚ) / 1152921504606846976, (2756209 : ℚ) / 1152921504606846976⟩, ⟨(-1219243 : ℚ) / 576460752303423488, (2438485 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-858296413769 : ℚ) / 1152921504606846976, (-415901647957 : ℚ) / 576460752303423488⟩, ⟨(-1020920438491 : ℚ) / 576460752303423488, (-60369940509 : ℚ) / 36028797018963968⟩, ⟨(242085717981 : ℚ) / 1152921504606846976, (15383803359 : ℚ) / 36028797018963968⟩], ![⟨(-378776923332751 : ℚ) / 1152921504606846976, (-375793453306877 : ℚ) / 1152921504606846976⟩, ⟨(43059608931891 : ℚ) / 576460752303423488, (133995042972953 : ℚ) / 1152921504606846976⟩, ⟨(-3186251955141 : ℚ) / 144115188075855872, (-392032166453 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg8Trace.Q2.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Trace.Q0TangentStep0
import ABCFlow.Leg3Trace.Q0Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-10935 : ℚ) / 1152921504606846976, (1367 : ℚ) / 144115188075855872⟩, ⟨(-10815 : ℚ) / 1152921504606846976, (10815 : ℚ) / 1152921504606846976⟩, ⟨(-9567 : ℚ) / 1152921504606846976, (299 : ℚ) / 36028797018963968⟩], ![⟨(-1387809 : ℚ) / 576460752303423488, (2775617 : ℚ) / 1152921504606846976⟩, ⟨(-2749027 : ℚ) / 1152921504606846976, (1374513 : ℚ) / 576460752303423488⟩, ⟨(-18999 : ℚ) / 9007199254740992, (1215937 : ℚ) / 576460752303423488⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-87250237529 : ℚ) / 144115188075855872, (-676308702477 : ℚ) / 1152921504606846976⟩, ⟨(-1662795010763 : ℚ) / 1152921504606846976, (-1573354002413 : ℚ) / 1152921504606846976⟩, ⟨(49330717739 : ℚ) / 288230376151711744, (401249501629 : ℚ) / 1152921504606846976⟩], ![⟨(-378917269723959 : ℚ) / 1152921504606846976, (-375909204789615 : ℚ) / 1152921504606846976⟩, ⟨(85930001764367 : ℚ) / 1152921504606846976, (133816322623519 : ℚ) / 1152921504606846976⟩, ⟨(-25216013314283 : ℚ) / 1152921504606846976, (-3101994814549 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg3Trace.Q0.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

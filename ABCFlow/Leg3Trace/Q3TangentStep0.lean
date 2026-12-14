/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg3Trace.Q3Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-539 : ℚ) / 144115188075855872, (4313 : ℚ) / 1152921504606846976⟩, ⟨(-577 : ℚ) / 144115188075855872, (577 : ℚ) / 144115188075855872⟩, ⟨(-133 : ℚ) / 36028797018963968, (4255 : ℚ) / 1152921504606846976⟩], ![⟨(-539599 : ℚ) / 576460752303423488, (1079197 : ℚ) / 1152921504606846976⟩, ⟨(-577609 : ℚ) / 576460752303423488, (1155217 : ℚ) / 1152921504606846976⟩, ⟨(-1065355 : ℚ) / 1152921504606846976, (532677 : ℚ) / 576460752303423488⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-361147778099 : ℚ) / 576460752303423488, (-695079085415 : ℚ) / 1152921504606846976⟩, ⟨(-395271114465 : ℚ) / 288230376151711744, (-1491584253027 : ℚ) / 1152921504606846976⟩, ⟨(-1056728773 : ℚ) / 576460752303423488, (204119681307 : ℚ) / 1152921504606846976⟩], ![⟨(-376786541902637 : ℚ) / 1152921504606846976, (-373787605012867 : ℚ) / 1152921504606846976⟩, ⟨(33420539449905 : ℚ) / 288230376151711744, (11262336442599 : ℚ) / 72057594037927936⟩, ⟨(-6309835522423 : ℚ) / 576460752303423488, (89996258975 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg3Trace.Q3.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3

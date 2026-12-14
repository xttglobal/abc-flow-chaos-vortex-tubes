/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.Leg2Trace.Q3Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-4639 : ℚ) / 1152921504606846976, (4639 : ℚ) / 1152921504606846976⟩, ⟨(-2483 : ℚ) / 576460752303423488, (2483 : ℚ) / 576460752303423488⟩, ⟨(-1145 : ℚ) / 288230376151711744, (1145 : ℚ) / 288230376151711744⟩], ![⟨(-1080831 : ℚ) / 1152921504606846976, (2111 : ℚ) / 2251799813685248⟩, ⟨(-289241 : ℚ) / 288230376151711744, (1156963 : ℚ) / 1152921504606846976⟩, ⟨(-133371 : ℚ) / 144115188075855872, (1066969 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-775452571347 : ℚ) / 1152921504606846976, (-746221015061 : ℚ) / 1152921504606846976⟩, ⟨(-849332018433 : ℚ) / 576460752303423488, (-801288297915 : ℚ) / 576460752303423488⟩, ⟨(-283726409 : ℚ) / 144115188075855872, (219296158517 : ℚ) / 1152921504606846976⟩], ![⟨(-376837514373427 : ℚ) / 1152921504606846976, (-186920891057825 : ℚ) / 576460752303423488⟩, ⟨(16695495609753 : ℚ) / 144115188075855872, (180085658872485 : ℚ) / 1152921504606846976⟩, ⟨(-12603727996603 : ℚ) / 1152921504606846976, (179815174645 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.Leg2Trace.Q3.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3

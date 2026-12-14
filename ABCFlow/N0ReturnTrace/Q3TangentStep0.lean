/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.N0ReturnTrace.Q3Step0

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box0 : Fin 2 → JetChecker.Box := RectangleSources.zeroTangents
def state0 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state0, box0⟩

def box1 : Fin 2 → JetChecker.Box := ![![⟨(-39 : ℚ) / 9007199254740992, (39 : ℚ) / 9007199254740992⟩, ⟨(-5343 : ℚ) / 1152921504606846976, (5343 : ℚ) / 1152921504606846976⟩, ⟨(-77 : ℚ) / 18014398509481984, (4927 : ℚ) / 1152921504606846976⟩], ![⟨(-1082095 : ℚ) / 1152921504606846976, (541047 : ℚ) / 576460752303423488⟩, ⟨(-579165 : ℚ) / 576460752303423488, (579165 : ℚ) / 576460752303423488⟩, ⟨(-534107 : ℚ) / 576460752303423488, (1068215 : ℚ) / 1152921504606846976⟩]]

def state1 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state1, box1⟩

def step0 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step0
  inputBox := box0
  outputBox := box1
  tubeBox := ![![⟨(-416765499813 : ℚ) / 576460752303423488, (-200531169035 : ℚ) / 288230376151711744⟩, ⟨(-1825859166325 : ℚ) / 1152921504606846976, (-215321593817 : ℚ) / 144115188075855872⟩, ⟨(-1219560171 : ℚ) / 576460752303423488, (235707658463 : ℚ) / 1152921504606846976⟩], ![⟨(-94208714940149 : ℚ) / 288230376151711744, (-186920172155659 : ℚ) / 576460752303423488⟩, ⟨(66783189593695 : ℚ) / 576460752303423488, (180088563728599 : ℚ) / 1152921504606846976⟩, ⟨(-12609114024297 : ℚ) / 1152921504606846976, (179738818105 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step0_accepted : step0.check = true := by
  apply step0.check_of_parts ABCFlow.N0ReturnTrace.Q3.step0_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

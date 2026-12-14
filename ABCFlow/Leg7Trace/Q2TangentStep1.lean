/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Trace.Q2TangentStep0
import ABCFlow.Leg7Trace.Q2Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-12699 : ℚ) / 1152921504606846976, (3175 : ℚ) / 288230376151711744⟩, ⟨(-3153 : ℚ) / 288230376151711744, (12613 : ℚ) / 1152921504606846976⟩, ⟨(-349 : ℚ) / 36028797018963968, (349 : ℚ) / 36028797018963968⟩], ![⟨(-2739299 : ℚ) / 1152921504606846976, (684825 : ℚ) / 288230376151711744⟩, ⟨(-2724061 : ℚ) / 1152921504606846976, (2724063 : ℚ) / 1152921504606846976⟩, ⟨(-1206005 : ℚ) / 576460752303423488, (2412011 : ℚ) / 1152921504606846976⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-837100161451 : ℚ) / 1152921504606846976, (-203192695641 : ℚ) / 288230376151711744⟩, ⟨(-975531050903 : ℚ) / 576460752303423488, (-1843653745155 : ℚ) / 1152921504606846976⟩, ⟨(114788842677 : ℚ) / 576460752303423488, (466934991625 : ℚ) / 1152921504606846976⟩], ![⟨(-188478373198485 : ℚ) / 576460752303423488, (-46767512248983 : ℚ) / 144115188075855872⟩, ⟨(89375621518621 : ℚ) / 1152921504606846976, (68536775015209 : ℚ) / 576460752303423488⟩, ⟨(-28039229074657 : ℚ) / 1152921504606846976, (-13824668283129 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg7Trace.Q2.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2

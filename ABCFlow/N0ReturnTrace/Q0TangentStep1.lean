/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnTrace.Q0TangentStep0
import ABCFlow.N0ReturnTrace.Q0Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-12661 : ℚ) / 1152921504606846976, (3165 : ℚ) / 288230376151711744⟩, ⟨(-12519 : ℚ) / 1152921504606846976, (12519 : ℚ) / 1152921504606846976⟩, ⟨(-11077 : ℚ) / 1152921504606846976, (11077 : ℚ) / 1152921504606846976⟩], ![⟨(-1391417 : ℚ) / 576460752303423488, (173927 : ℚ) / 72057594037927936⟩, ⟨(-2756191 : ℚ) / 1152921504606846976, (2756191 : ℚ) / 1152921504606846976⟩, ⟨(-2438215 : ℚ) / 1152921504606846976, (304777 : ℚ) / 144115188075855872⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-805498862477 : ℚ) / 1152921504606846976, (-195116838983 : ℚ) / 288230376151711744⟩, ⟨(-480037706487 : ℚ) / 288230376151711744, (-1816933148153 : ℚ) / 1152921504606846976⟩, ⟨(227862179719 : ℚ) / 1152921504606846976, (463348106943 : ℚ) / 1152921504606846976⟩], ![⟨(-378962234488487 : ℚ) / 1152921504606846976, (-93989451484813 : ℚ) / 288230376151711744⟩, ⟨(85808809215443 : ℚ) / 1152921504606846976, (133700739801277 : ℚ) / 1152921504606846976⟩, ⟨(-12598033334185 : ℚ) / 576460752303423488, (-6198830892983 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.N0ReturnTrace.Q0.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

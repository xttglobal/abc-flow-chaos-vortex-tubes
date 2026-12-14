/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Trace.Q2TangentStep0
import ABCFlow.Leg3Trace.Q2Step1

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-1367 : ℚ) / 144115188075855872, (1367 : ℚ) / 144115188075855872⟩, ⟨(-10817 : ℚ) / 1152921504606846976, (169 : ℚ) / 18014398509481984⟩, ⟨(-299 : ℚ) / 36028797018963968, (4783 : ℚ) / 576460752303423488⟩], ![⟨(-2775443 : ℚ) / 1152921504606846976, (2775443 : ℚ) / 1152921504606846976⟩, ⟨(-2749023 : ℚ) / 1152921504606846976, (2749023 : ℚ) / 1152921504606846976⟩, ⟨(-1215953 : ℚ) / 576460752303423488, (1215953 : ℚ) / 576460752303423488⟩]]

def state2 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(-349013040573 : ℚ) / 576460752303423488, (-676347006119 : ℚ) / 1152921504606846976⟩, ⟨(-1662807087205 : ℚ) / 1152921504606846976, (-98334995673 : ℚ) / 72057594037927936⟩, ⟨(98650050077 : ℚ) / 576460752303423488, (200601990529 : ℚ) / 576460752303423488⟩], ![⟨(-47363721507569 : ℚ) / 144115188075855872, (-93976308399995 : ℚ) / 288230376151711744⟩, ⟨(85927883203247 : ℚ) / 1152921504606846976, (4181692955333 : ℚ) / 36028797018963968⟩, ⟨(-25246982628159 : ℚ) / 1152921504606846976, (-6211706791609 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts ABCFlow.Leg3Trace.Q2.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

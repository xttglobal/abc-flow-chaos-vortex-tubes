/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState48
import ABCFlow.Leg7Data.Q1TangentState47
import ABCFlow.Leg7Trace.Q1Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(107664115697993 : ℚ) / 1152921504606846976, (31551125158815 : ℚ) / 288230376151711744⟩, ⟨(-88612240563057 : ℚ) / 1152921504606846976, (-73695532344535 : ℚ) / 1152921504606846976⟩, ⟨(37502304231385 : ℚ) / 576460752303423488, (88742682860869 : ℚ) / 1152921504606846976⟩], ![⟨(272677017007031 : ℚ) / 576460752303423488, (80750816780247 : ℚ) / 144115188075855872⟩, ⟨(-1073077488802529 : ℚ) / 1152921504606846976, (-63434450726357 : ℚ) / 72057594037927936⟩, ⟨(-167156915596007 : ℚ) / 1152921504606846976, (-28435041092911 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg7Trace.Q1.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

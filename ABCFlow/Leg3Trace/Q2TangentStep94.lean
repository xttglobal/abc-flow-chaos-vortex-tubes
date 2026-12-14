/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState95
import ABCFlow.Leg3Data.Q2TangentState94
import ABCFlow.Leg3Trace.Q2Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-188153461503 : ℚ) / 1125899906842624, (-81365156207191 : ℚ) / 576460752303423488⟩, ⟨(-1018243426641493 : ℚ) / 1152921504606846976, (-468183779767385 : ℚ) / 576460752303423488⟩, ⟨(-524460773930351 : ℚ) / 576460752303423488, (-241695171370893 : ℚ) / 288230376151711744⟩], ![⟨(-776191720755513 : ℚ) / 1152921504606846976, (-83276698687553 : ℚ) / 144115188075855872⟩, ⟨(-1040405945650343 : ℚ) / 288230376151711744, (-953419969825381 : ℚ) / 288230376151711744⟩, ⟨(-4142004883389659 : ℚ) / 1152921504606846976, (-3784180289891425 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg3Trace.Q2.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

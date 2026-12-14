/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState26
import ABCFlow.N0ReturnData.Q0TangentState25
import ABCFlow.N0ReturnTrace.Q0Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(4681687045115 : ℚ) / 1152921504606846976, (5317455504161 : ℚ) / 1152921504606846976⟩, ⟨(-238319678925 : ℚ) / 288230376151711744, (-91522368583 : ℚ) / 144115188075855872⟩, ⟨(4297305700545 : ℚ) / 1152921504606846976, (4746537080583 : ℚ) / 1152921504606846976⟩], ![⟨(-27266877747067 : ℚ) / 1152921504606846976, (-19174416892293 : ℚ) / 1152921504606846976⟩, ⟨(-670291446624387 : ℚ) / 1152921504606846976, (-161252433508679 : ℚ) / 288230376151711744⟩, ⟨(-624862005977257 : ℚ) / 1152921504606846976, (-300987658679407 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.N0ReturnTrace.Q0.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

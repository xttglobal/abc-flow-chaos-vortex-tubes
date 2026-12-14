/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState12
import ABCFlow.Leg8Data.Q2TangentState11
import ABCFlow.Leg8Trace.Q2Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(50942869301 : ℚ) / 144115188075855872, (625912337911 : ℚ) / 1152921504606846976⟩, ⟨(-656172605599 : ℚ) / 576460752303423488, (-1128164198513 : ℚ) / 1152921504606846976⟩, ⟨(747359440935 : ℚ) / 576460752303423488, (1556494382865 : ℚ) / 1152921504606846976⟩], ![⟨(-29406793929841 : ℚ) / 144115188075855872, (-52293392921255 : ℚ) / 288230376151711744⟩, ⟨(-297949677818493 : ℚ) / 1152921504606846976, (-33630572236827 : ℚ) / 144115188075855872⟩, ⟨(-260852086196111 : ℚ) / 1152921504606846976, (-232038497585709 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg8Trace.Q2.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState51
import ABCFlow.Leg8Data.Q0TangentState50
import ABCFlow.Leg8Trace.Q0Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(192291939581543 : ℚ) / 1152921504606846976, (225189988952589 : ℚ) / 1152921504606846976⟩, ⟨(-173072839657289 : ℚ) / 1152921504606846976, (-144586735923669 : ℚ) / 1152921504606846976⟩, ⟨(17447975569221 : ℚ) / 144115188075855872, (41269658899577 : ℚ) / 288230376151711744⟩], ![⟨(480587513011387 : ℚ) / 576460752303423488, (1134066193814277 : ℚ) / 1152921504606846976⟩, ⟨(-1368844701532001 : ℚ) / 1152921504606846976, (-77211702989069 : ℚ) / 72057594037927936⟩, ⟨(340285523140829 : ℚ) / 1152921504606846976, (32008843292889 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg8Trace.Q0.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0

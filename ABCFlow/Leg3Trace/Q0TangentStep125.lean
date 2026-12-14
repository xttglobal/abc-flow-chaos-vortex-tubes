/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState126
import ABCFlow.Leg3Data.Q0TangentState125
import ABCFlow.Leg3Trace.Q0Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(104270618807563 : ℚ) / 288230376151711744, (489635085456869 : ℚ) / 1152921504606846976⟩, ⟨(299388126190639 : ℚ) / 1152921504606846976, (92657405937601 : ℚ) / 288230376151711744⟩, ⟨(-139659673831149 : ℚ) / 288230376151711744, (-60885240149047 : ℚ) / 144115188075855872⟩], ![⟨(1019514717742353 : ℚ) / 576460752303423488, (2422561784328145 : ℚ) / 1152921504606846976⟩, ⟨(1562137267125773 : ℚ) / 1152921504606846976, (120857365997389 : ℚ) / 72057594037927936⟩, ⟨(-346216268266429 : ℚ) / 144115188075855872, (-148439473042251 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg3Trace.Q0.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

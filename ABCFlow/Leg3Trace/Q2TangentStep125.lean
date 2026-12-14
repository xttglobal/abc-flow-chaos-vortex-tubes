/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState126
import ABCFlow.Leg3Data.Q2TangentState125
import ABCFlow.Leg3Trace.Q2Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(416648651348875 : ℚ) / 1152921504606846976, (489281545440995 : ℚ) / 1152921504606846976⟩, ⟨(37341606243717 : ℚ) / 144115188075855872, (370092161731375 : ℚ) / 1152921504606846976⟩, ⟨(-558445644829657 : ℚ) / 1152921504606846976, (-486791192037751 : ℚ) / 1152921504606846976⟩], ![⟨(1025151758389699 : ℚ) / 576460752303423488, (1218333597134981 : ℚ) / 576460752303423488⟩, ⟨(392140948067419 : ℚ) / 288230376151711744, (971542287887365 : ℚ) / 576460752303423488⟩, ⟨(-1393284683911343 : ℚ) / 576460752303423488, (-2388920752852795 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg3Trace.Q2.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2

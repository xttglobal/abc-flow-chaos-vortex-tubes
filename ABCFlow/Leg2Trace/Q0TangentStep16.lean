/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState17
import ABCFlow.Leg2Data.Q0TangentState16
import ABCFlow.Leg2Trace.Q0Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(335150245185 : ℚ) / 288230376151711744, (1559314862037 : ℚ) / 1152921504606846976⟩, ⟨(-127730549979 : ℚ) / 288230376151711744, (-206277160793 : ℚ) / 576460752303423488⟩, ⟨(875968020815 : ℚ) / 576460752303423488, (1899697663343 : ℚ) / 1152921504606846976⟩], ![⟨(-128601367501041 : ℚ) / 1152921504606846976, (-13851011760371 : ℚ) / 144115188075855872⟩, ⟨(-431233822477135 : ℚ) / 1152921504606846976, (-404159925505413 : ℚ) / 1152921504606846976⟩, ⟨(-199016642730089 : ℚ) / 576460752303423488, (-92636835216643 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg2Trace.Q0.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState18
import ABCFlow.Leg6Data.Q3TangentState17
import ABCFlow.Leg6Trace.Q3Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(-564306978511 : ℚ) / 36028797018963968, (-17892611161457 : ℚ) / 1152921504606846976⟩, ⟨(-22081985510093 : ℚ) / 1152921504606846976, (-20702239084747 : ℚ) / 1152921504606846976⟩, ⟨(-1651716342817 : ℚ) / 1152921504606846976, (-428318454377 : ℚ) / 576460752303423488⟩], ![⟨(-148175142710445 : ℚ) / 1152921504606846976, (-130797914193247 : ℚ) / 1152921504606846976⟩, ⟨(280801344879089 : ℚ) / 1152921504606846976, (39818401079525 : ℚ) / 144115188075855872⟩, ⟨(189504292703619 : ℚ) / 576460752303423488, (430989873036307 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg6Trace.Q3.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

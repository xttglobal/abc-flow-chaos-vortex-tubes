/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState65
import ABCFlow.Leg6Data.Q3TangentState64
import ABCFlow.Leg6Trace.Q3Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(-127935955703639 : ℚ) / 1152921504606846976, (-1850522896377 : ℚ) / 18014398509481984⟩, ⟨(-158221837051361 : ℚ) / 1152921504606846976, (-149363663567925 : ℚ) / 1152921504606846976⟩, ⟨(114451013258499 : ℚ) / 1152921504606846976, (119773188358953 : ℚ) / 1152921504606846976⟩], ![⟨(-1126312247312737 : ℚ) / 1152921504606846976, (-257908681651691 : ℚ) / 288230376151711744⟩, ⟨(-1590321657793129 : ℚ) / 1152921504606846976, (-746026611589389 : ℚ) / 576460752303423488⟩, ⟨(1158965516154887 : ℚ) / 1152921504606846976, (597893195073041 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg6Trace.Q3.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

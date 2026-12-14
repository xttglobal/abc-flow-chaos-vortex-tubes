/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState126
import ABCFlow.Leg6Data.Q3TangentState125
import ABCFlow.Leg6Trace.Q3Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(-60636627346309 : ℚ) / 72057594037927936, (-901446697348733 : ℚ) / 1152921504606846976⟩, ⟨(416089567817963 : ℚ) / 576460752303423488, (444993632775361 : ℚ) / 576460752303423488⟩, ⟨(-86254094210329 : ℚ) / 144115188075855872, (-614742047677943 : ℚ) / 1152921504606846976⟩], ![⟨(3859207219115705 : ℚ) / 1152921504606846976, (4223054100537305 : ℚ) / 1152921504606846976⟩, ⟨(-573036100329653 : ℚ) / 144115188075855872, (-1062892781454881 : ℚ) / 288230376151711744⟩, ⟨(1620052150377917 : ℚ) / 576460752303423488, (1770368053246987 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg6Trace.Q3.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

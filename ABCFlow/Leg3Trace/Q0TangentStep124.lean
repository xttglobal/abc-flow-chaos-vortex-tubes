/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState125
import ABCFlow.Leg3Data.Q0TangentState124
import ABCFlow.Leg3Trace.Q0Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(360048183336435 : ℚ) / 1152921504606846976, (212548296057475 : ℚ) / 576460752303423488⟩, ⟨(60079338705137 : ℚ) / 288230376151711744, (306562857513797 : ℚ) / 1152921504606846976⟩, ⟨(-31029924902925 : ℚ) / 72057594037927936, (-432229522819623 : ℚ) / 1152921504606846976⟩], ![⟨(1761045839283079 : ℚ) / 1152921504606846976, (2103361629672229 : ℚ) / 1152921504606846976⟩, ⟨(1273690884926125 : ℚ) / 1152921504606846976, (1616677926025939 : ℚ) / 1152921504606846976⟩, ⟨(-2449803599447001 : ℚ) / 1152921504606846976, (-1047150947847617 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg3Trace.Q0.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

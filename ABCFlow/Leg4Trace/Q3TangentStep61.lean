/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState62
import ABCFlow.Leg4Data.Q3TangentState61
import ABCFlow.Leg4Trace.Q3Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(159255027275755 : ℚ) / 288230376151711744, (684876498129009 : ℚ) / 1152921504606846976⟩, ⟨(-632530079108789 : ℚ) / 1152921504606846976, (-581031839177073 : ℚ) / 1152921504606846976⟩, ⟨(125543624013779 : ℚ) / 288230376151711744, (135137760229777 : ℚ) / 288230376151711744⟩], ![⟨(1734233344922623 : ℚ) / 576460752303423488, (233787639673621 : ℚ) / 72057594037927936⟩, ⟨(-962486029979349 : ℚ) / 288230376151711744, (-890436144818329 : ℚ) / 288230376151711744⟩, ⟨(354391984784303 : ℚ) / 144115188075855872, (1551035491306153 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg4Trace.Q3.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

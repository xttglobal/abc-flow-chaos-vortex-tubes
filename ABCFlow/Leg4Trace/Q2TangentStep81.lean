/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState82
import ABCFlow.Leg4Data.Q2TangentState81
import ABCFlow.Leg4Trace.Q2Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(124092002848547 : ℚ) / 1152921504606846976, (67777442820799 : ℚ) / 576460752303423488⟩, ⟨(-58050154210177 : ℚ) / 288230376151711744, (-108731126966423 : ℚ) / 576460752303423488⟩, ⟨(-239835309585477 : ℚ) / 1152921504606846976, (-103459264741283 : ℚ) / 576460752303423488⟩], ![⟨(406546198740309 : ℚ) / 1152921504606846976, (236191704244891 : ℚ) / 576460752303423488⟩, ⟨(-485936925109193 : ℚ) / 576460752303423488, (-938432760225131 : ℚ) / 1152921504606846976⟩, ⟨(-640168428337779 : ℚ) / 1152921504606846976, (-31473560414713 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg4Trace.Q2.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

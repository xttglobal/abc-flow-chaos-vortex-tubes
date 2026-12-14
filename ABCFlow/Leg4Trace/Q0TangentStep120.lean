/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState121
import ABCFlow.Leg4Data.Q0TangentState120
import ABCFlow.Leg4Trace.Q0Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(181169890190851 : ℚ) / 1152921504606846976, (216348857017875 : ℚ) / 1152921504606846976⟩, ⟨(-546601662193 : ℚ) / 144115188075855872, (21219443306405 : ℚ) / 576460752303423488⟩, ⟨(-165123939513141 : ℚ) / 576460752303423488, (-152542197981927 : ℚ) / 576460752303423488⟩], ![⟨(748201530236889 : ℚ) / 1152921504606846976, (225454375182787 : ℚ) / 288230376151711744⟩, ⟨(79643384094597 : ℚ) / 1152921504606846976, (2137612161929 : ℚ) / 9007199254740992⟩, ⟨(-160762595478359 : ℚ) / 144115188075855872, (-576277339767277 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg4Trace.Q0.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

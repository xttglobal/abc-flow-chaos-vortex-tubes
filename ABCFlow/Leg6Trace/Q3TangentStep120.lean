/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState121
import ABCFlow.Leg6Data.Q3TangentState120
import ABCFlow.Leg6Trace.Q3Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(-974172149674239 : ℚ) / 1152921504606846976, (-445055656738245 : ℚ) / 576460752303423488⟩, ⟨(760941338345265 : ℚ) / 1152921504606846976, (212156790145955 : ℚ) / 288230376151711744⟩, ⟨(-370768341019083 : ℚ) / 576460752303423488, (-679259597476271 : ℚ) / 1152921504606846976⟩], ![⟨(3936502083756031 : ℚ) / 1152921504606846976, (4330007850569927 : ℚ) / 1152921504606846976⟩, ⟨(-4529597189055013 : ℚ) / 1152921504606846976, (-4126072919830711 : ℚ) / 1152921504606846976⟩, ⟨(1547628249239181 : ℚ) / 576460752303423488, (869743340787277 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg6Trace.Q3.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState65
import ABCFlow.Leg8Data.Q3TangentState64
import ABCFlow.Leg8Trace.Q3Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(661728353196795 : ℚ) / 1152921504606846976, (355015633426345 : ℚ) / 576460752303423488⟩, ⟨(-672696527418935 : ℚ) / 1152921504606846976, (-157855433313705 : ℚ) / 288230376151711744⟩, ⟨(475384025073527 : ℚ) / 1152921504606846976, (526115084150261 : ℚ) / 1152921504606846976⟩], ![⟨(1680002251235509 : ℚ) / 576460752303423488, (1820938285261661 : ℚ) / 576460752303423488⟩, ⟨(-3857172176581649 : ℚ) / 1152921504606846976, (-3600723792802387 : ℚ) / 1152921504606846976⟩, ⟨(2763401333352221 : ℚ) / 1152921504606846976, (1503127244093433 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg8Trace.Q3.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3

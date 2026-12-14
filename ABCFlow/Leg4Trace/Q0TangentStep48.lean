/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState49
import ABCFlow.Leg4Data.Q0TangentState48
import ABCFlow.Leg4Trace.Q0Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(108470811258237 : ℚ) / 1152921504606846976, (15914578391669 : ℚ) / 144115188075855872⟩, ⟨(-11675386800325 : ℚ) / 144115188075855872, (-77750009639137 : ℚ) / 1152921504606846976⟩, ⟨(19451198952045 : ℚ) / 288230376151711744, (92274648880869 : ℚ) / 1152921504606846976⟩], ![⟨(279329028922871 : ℚ) / 576460752303423488, (10348757972905 : ℚ) / 18014398509481984⟩, ⟨(-124749494830441 : ℚ) / 144115188075855872, (-932156779389005 : ℚ) / 1152921504606846976⟩, ⟨(-32222906256393 : ℚ) / 1152921504606846976, (80611283330369 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg4Trace.Q0.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

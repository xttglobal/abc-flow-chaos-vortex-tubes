/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState6
import ABCFlow.Leg4Data.Q2TangentState5
import ABCFlow.Leg4Trace.Q2Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-252334830561 : ℚ) / 576460752303423488, (-414646513273 : ℚ) / 1152921504606846976⟩, ⟨(-408589369515 : ℚ) / 288230376151711744, (-795365366339 : ℚ) / 576460752303423488⟩, ⟨(100227960585 : ℚ) / 144115188075855872, (926745701151 : ℚ) / 1152921504606846976⟩], ![⟨(-364644701542311 : ℚ) / 1152921504606846976, (-175561299749659 : ℚ) / 576460752303423488⟩, ⟨(-50079311781569 : ℚ) / 576460752303423488, (-53576990251963 : ℚ) / 1152921504606846976⟩, ⟨(-96332880962941 : ℚ) / 1152921504606846976, (-37281566175747 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg4Trace.Q2.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

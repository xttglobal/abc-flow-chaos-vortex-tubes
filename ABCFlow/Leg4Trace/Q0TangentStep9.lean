/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState10
import ABCFlow.Leg4Data.Q0TangentState9
import ABCFlow.Leg4Trace.Q0Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-7386259897 : ℚ) / 576460752303423488, (73639957877 : ℚ) / 576460752303423488⟩, ⟨(-1280094459815 : ℚ) / 1152921504606846976, (-1139928616971 : ℚ) / 1152921504606846976⟩, ⟨(1069785003409 : ℚ) / 1152921504606846976, (1108074922005 : ℚ) / 1152921504606846976⟩], ![⟨(-35847216337885 : ℚ) / 144115188075855872, (-65154735516981 : ℚ) / 288230376151711744⟩, ⟨(-120762296436217 : ℚ) / 576460752303423488, (-12997062649465 : ℚ) / 72057594037927936⟩, ⟨(-203701231321317 : ℚ) / 1152921504606846976, (-174870115090449 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg4Trace.Q0.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

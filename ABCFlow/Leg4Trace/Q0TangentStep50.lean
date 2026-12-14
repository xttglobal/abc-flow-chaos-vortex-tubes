/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState51
import ABCFlow.Leg4Data.Q0TangentState50
import ABCFlow.Leg4Trace.Q0Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(149251343197431 : ℚ) / 1152921504606846976, (175111321102839 : ℚ) / 1152921504606846976⟩, ⟨(-134159056933475 : ℚ) / 1152921504606846976, (-111926176347053 : ℚ) / 1152921504606846976⟩, ⟨(109289230386199 : ℚ) / 1152921504606846976, (64790110185709 : ℚ) / 576460752303423488⟩], ![⟨(24346972527319 : ℚ) / 36028797018963968, (921898360652651 : ℚ) / 1152921504606846976⟩, ⟨(-295613314336679 : ℚ) / 288230376151711744, (-269301808577263 : ℚ) / 288230376151711744⟩, ⟨(103394393897901 : ℚ) / 576460752303423488, (353843416754383 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg4Trace.Q0.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

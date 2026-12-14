/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState82
import ABCFlow.Leg3Data.Q0TangentState81
import ABCFlow.Leg3Trace.Q0Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(12449899437909 : ℚ) / 144115188075855872, (55316389948965 : ℚ) / 576460752303423488⟩, ⟨(-236269304169451 : ℚ) / 1152921504606846976, (-216438493496043 : ℚ) / 1152921504606846976⟩, ⟨(-8150114823587 : ℚ) / 36028797018963968, (-14307151979733 : ℚ) / 72057594037927936⟩], ![⟨(86935392150691 : ℚ) / 288230376151711744, (802966056799 : ℚ) / 2251799813685248⟩, ⟨(-8612566641721 : ℚ) / 9007199254740992, (-259157111522163 : ℚ) / 288230376151711744⟩, ⟨(-863856240750965 : ℚ) / 1152921504606846976, (-179105369369213 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg3Trace.Q0.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

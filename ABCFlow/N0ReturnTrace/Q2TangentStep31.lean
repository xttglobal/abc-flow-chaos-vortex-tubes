/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState32
import ABCFlow.N0ReturnData.Q2TangentState31
import ABCFlow.N0ReturnTrace.Q2Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(1286192853605 : ℚ) / 144115188075855872, (5907391103727 : ℚ) / 576460752303423488⟩, ⟨(-1041567466511 : ℚ) / 288230376151711744, (-3315977310551 : ℚ) / 1152921504606846976⟩, ⟨(1002905367043 : ℚ) / 144115188075855872, (4496262351829 : ℚ) / 576460752303423488⟩], ![⟨(21974252813661 : ℚ) / 1152921504606846976, (16067834715233 : ℚ) / 576460752303423488⟩, ⟨(-96755155956087 : ℚ) / 144115188075855872, (-189900021704913 : ℚ) / 288230376151711744⟩, ⟨(-693127197110013 : ℚ) / 1152921504606846976, (-171577330394759 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.N0ReturnTrace.Q2.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

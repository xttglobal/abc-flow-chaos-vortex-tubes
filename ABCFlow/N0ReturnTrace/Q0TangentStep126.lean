/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState127
import ABCFlow.N0ReturnData.Q0TangentState126
import ABCFlow.N0ReturnTrace.Q0Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(552537250482131 : ℚ) / 1152921504606846976, (610802676358511 : ℚ) / 1152921504606846976⟩, ⟨(26197430747959 : ℚ) / 72057594037927936, (236994823315487 : ℚ) / 576460752303423488⟩, ⟨(-171444017747921 : ℚ) / 288230376151711744, (-314103501762673 : ℚ) / 576460752303423488⟩], ![⟨(1201492558896471 : ℚ) / 576460752303423488, (672061213493381 : ℚ) / 288230376151711744⟩, ⟨(961550358552143 : ℚ) / 576460752303423488, (1093875055331217 : ℚ) / 576460752303423488⟩, ⟨(-1516636003411015 : ℚ) / 576460752303423488, (-685158283921845 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.N0ReturnTrace.Q0.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

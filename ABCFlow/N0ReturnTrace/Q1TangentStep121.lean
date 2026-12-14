/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState122
import ABCFlow.N0ReturnData.Q1TangentState121
import ABCFlow.N0ReturnTrace.Q1Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(131134865964881 : ℚ) / 576460752303423488, (19514646805767 : ℚ) / 72057594037927936⟩, ⟨(109403741267665 : ℚ) / 1152921504606846976, (41662900490197 : ℚ) / 288230376151711744⟩, ⟨(-401420539258379 : ℚ) / 1152921504606846976, (-354839028600341 : ℚ) / 1152921504606846976⟩], ![⟨(1150945620477287 : ℚ) / 1152921504606846976, (1382689942665841 : ℚ) / 1152921504606846976⟩, ⟨(582272870587087 : ℚ) / 1152921504606846976, (420100129780969 : ℚ) / 576460752303423488⟩, ⟨(-432205534608167 : ℚ) / 288230376151711744, (-1491687507478547 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.N0ReturnTrace.Q1.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

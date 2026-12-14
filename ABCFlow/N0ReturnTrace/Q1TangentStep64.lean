/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState65
import ABCFlow.N0ReturnData.Q1TangentState64
import ABCFlow.N0ReturnTrace.Q1Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(38066464195837 : ℚ) / 72057594037927936, (327637900745443 : ℚ) / 576460752303423488⟩, ⟨(-621367651955307 : ℚ) / 1152921504606846976, (-145383327080481 : ℚ) / 288230376151711744⟩, ⟨(435586763664113 : ℚ) / 1152921504606846976, (30255059086151 : ℚ) / 72057594037927936⟩], ![⟨(817333103676743 : ℚ) / 288230376151711744, (1777124102851595 : ℚ) / 576460752303423488⟩, ⟨(-3771765904073435 : ℚ) / 1152921504606846976, (-1755330726994575 : ℚ) / 576460752303423488⟩, ⟨(84028180018753 : ℚ) / 36028797018963968, (45870327152729 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.N0ReturnTrace.Q1.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1

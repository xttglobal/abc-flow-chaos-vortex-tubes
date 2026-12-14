/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState21
import ABCFlow.N0ReturnData.Q3TangentState20
import ABCFlow.N0ReturnTrace.Q3Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2502843257531 : ℚ) / 1152921504606846976, (709802259381 : ℚ) / 288230376151711744⟩, ⟨(-341935649437 : ℚ) / 1152921504606846976, (-40301268953 : ℚ) / 144115188075855872⟩, ⟨(332696718389 : ℚ) / 144115188075855872, (730585402329 : ℚ) / 288230376151711744⟩], ![⟨(-73210426793323 : ℚ) / 1152921504606846976, (-30749230639801 : ℚ) / 576460752303423488⟩, ⟨(-135388067355865 : ℚ) / 288230376151711744, (-256873592762127 : ℚ) / 576460752303423488⟩, ⟨(-506178141965251 : ℚ) / 1152921504606846976, (-29945344009481 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.N0ReturnTrace.Q3.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

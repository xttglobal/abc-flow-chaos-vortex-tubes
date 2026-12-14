/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState9
import ABCFlow.N0ReturnData.Q3TangentState8
import ABCFlow.N0ReturnTrace.Q3Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-200113042849 : ℚ) / 1152921504606846976, (-12646899135 : ℚ) / 1152921504606846976⟩, ⟨(-431516697321 : ℚ) / 288230376151711744, (-1565723906305 : ℚ) / 1152921504606846976⟩, ⟨(79003023711 : ℚ) / 72057594037927936, (331603082541 : ℚ) / 288230376151711744⟩], ![⟨(-77843371948447 : ℚ) / 288230376151711744, (-286222803391585 : ℚ) / 1152921504606846976⟩, ⟨(-26491695608641 : ℚ) / 144115188075855872, (-87606434664927 : ℚ) / 576460752303423488⟩, ⟨(-43594665957605 : ℚ) / 288230376151711744, (-73101836650973 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.N0ReturnTrace.Q3.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState34
import ABCFlow.N0ReturnData.Q0TangentState33
import ABCFlow.N0ReturnTrace.Q0Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(6795628322923 : ℚ) / 576460752303423488, (7833083344079 : ℚ) / 576460752303423488⟩, ⟨(-1612519859461 : ℚ) / 288230376151711744, (-5198800140541 : ℚ) / 1152921504606846976⟩, ⟨(10116300163995 : ℚ) / 1152921504606846976, (714286426063 : ℚ) / 72057594037927936⟩], ![⟨(42709326372933 : ℚ) / 1152921504606846976, (6917894518673 : ℚ) / 144115188075855872⟩, ⟨(-789304905116839 : ℚ) / 1152921504606846976, (-779461703653057 : ℚ) / 1152921504606846976⟩, ⟨(-688440570076355 : ℚ) / 1152921504606846976, (-681521987023427 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.N0ReturnTrace.Q0.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

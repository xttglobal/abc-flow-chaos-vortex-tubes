/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState112
import ABCFlow.N0ReturnData.Q2TangentState111
import ABCFlow.N0ReturnTrace.Q2Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(34326489798597 : ℚ) / 1152921504606846976, (52861711164837 : ℚ) / 1152921504606846976⟩, ⟨(-137945536210813 : ℚ) / 576460752303423488, (-230206685106027 : ℚ) / 1152921504606846976⟩, ⟨(-175113055295403 : ℚ) / 576460752303423488, (-39195073607057 : ℚ) / 144115188075855872⟩], ![⟨(235522232859247 : ℚ) / 1152921504606846976, (305195766594253 : ℚ) / 1152921504606846976⟩, ⟨(-994465508909963 : ℚ) / 1152921504606846976, (-814151920444891 : ℚ) / 1152921504606846976⟩, ⟨(-1269544971620709 : ℚ) / 1152921504606846976, (-570062134861001 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.N0ReturnTrace.Q2.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState31
import ABCFlow.N0ReturnData.Q3TangentState30
import ABCFlow.N0ReturnTrace.Q3Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(1122403207903 : ℚ) / 144115188075855872, (5144997706715 : ℚ) / 576460752303423488⟩, ⟨(-414540550551 : ℚ) / 144115188075855872, (-2620207473371 : ℚ) / 1152921504606846976⟩, ⟨(7183398126307 : ℚ) / 1152921504606846976, (4011792904993 : ℚ) / 576460752303423488⟩], ![⟨(12954106762713 : ℚ) / 1152921504606846976, (1391042794857 : ℚ) / 72057594037927936⟩, ⟨(-762877106790397 : ℚ) / 1152921504606846976, (-373065603171001 : ℚ) / 576460752303423488⟩, ⟨(-345468628752985 : ℚ) / 576460752303423488, (-340240790320825 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.N0ReturnTrace.Q3.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

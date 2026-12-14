/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState20
import ABCFlow.N0ReturnData.Q2TangentState19
import ABCFlow.N0ReturnTrace.Q2Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(1100660414355 : ℚ) / 576460752303423488, (19559288329 : ℚ) / 9007199254740992⟩, ⟨(-358687756663 : ℚ) / 1152921504606846976, (-157477792483 : ℚ) / 576460752303423488⟩, ⟨(2429418403225 : ℚ) / 1152921504606846976, (332816261131 : ℚ) / 144115188075855872⟩], ![⟨(-42501556630395 : ℚ) / 576460752303423488, (-72042046221855 : ℚ) / 1152921504606846976⟩, ⟨(-256925859354379 : ℚ) / 576460752303423488, (-486096382647331 : ℚ) / 1152921504606846976⟩, ⟨(-239739252134173 : ℚ) / 576460752303423488, (-452247794742165 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.N0ReturnTrace.Q2.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

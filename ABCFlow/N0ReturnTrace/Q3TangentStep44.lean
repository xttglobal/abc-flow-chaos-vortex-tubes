/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState45
import ABCFlow.N0ReturnData.Q3TangentState44
import ABCFlow.N0ReturnTrace.Q3Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(17589407505061 : ℚ) / 288230376151711744, (82367409027985 : ℚ) / 1152921504606846976⟩, ⟨(-54830614429305 : ℚ) / 1152921504606846976, (-45499714188599 : ℚ) / 1152921504606846976⟩, ⟨(24275409116175 : ℚ) / 576460752303423488, (57218912941827 : ℚ) / 1152921504606846976⟩], ![⟨(359222892917265 : ℚ) / 1152921504606846976, (426172392109083 : ℚ) / 1152921504606846976⟩, ⟨(-890563574476123 : ℚ) / 1152921504606846976, (-430083388751167 : ℚ) / 576460752303423488⟩, ⟨(-38682997697395 : ℚ) / 144115188075855872, (-57796623498119 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.N0ReturnTrace.Q3.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

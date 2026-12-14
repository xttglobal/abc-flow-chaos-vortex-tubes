/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState98
import ABCFlow.N0ReturnData.Q3TangentState97
import ABCFlow.N0ReturnTrace.Q3Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-257119918393457 : ℚ) / 1152921504606846976, (-122557777515289 : ℚ) / 576460752303423488⟩, ⟨(-18892675974693 : ℚ) / 18014398509481984, (-295648880731809 : ℚ) / 288230376151711744⟩, ⟨(-1260130995585915 : ℚ) / 1152921504606846976, (-618050749920609 : ℚ) / 576460752303423488⟩], ![⟨(-434954164790433 : ℚ) / 576460752303423488, (-837557541632495 : ℚ) / 1152921504606846976⟩, ⟨(-4391513683360727 : ℚ) / 1152921504606846976, (-4271483994847401 : ℚ) / 1152921504606846976⟩, ⟨(-1111827550513127 : ℚ) / 288230376151711744, (-2166191585930985 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.N0ReturnTrace.Q3.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

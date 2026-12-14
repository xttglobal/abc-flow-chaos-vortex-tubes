/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState54
import ABCFlow.N0ReturnData.Q2TangentState53
import ABCFlow.N0ReturnTrace.Q2Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(289386738764679 : ℚ) / 1152921504606846976, (336040439910895 : ℚ) / 1152921504606846976⟩, ⟨(-68733282462329 : ℚ) / 288230376151711744, (-906806888475 : ℚ) / 4503599627370496⟩, ⟨(216206817118053 : ℚ) / 1152921504606846976, (63292396700121 : ℚ) / 288230376151711744⟩], ![⟨(1569518452574053 : ℚ) / 1152921504606846976, (916591721360739 : ℚ) / 576460752303423488⟩, ⟨(-1957441117940665 : ℚ) / 1152921504606846976, (-863030439592753 : ℚ) / 576460752303423488⟩, ⟨(941550715712935 : ℚ) / 1152921504606846976, (1192574067097899 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.N0ReturnTrace.Q2.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

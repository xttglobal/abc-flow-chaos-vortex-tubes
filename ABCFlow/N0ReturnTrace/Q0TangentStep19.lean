/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState20
import ABCFlow.N0ReturnData.Q0TangentState19
import ABCFlow.N0ReturnTrace.Q0Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(2201863662435 : ℚ) / 1152921504606846976, (2504274257859 : ℚ) / 1152921504606846976⟩, ⟨(-179230992397 : ℚ) / 576460752303423488, (-157385689451 : ℚ) / 576460752303423488⟩, ⟨(1215117886973 : ℚ) / 576460752303423488, (2663447100527 : ℚ) / 1152921504606846976⟩], ![⟨(-21269022960647 : ℚ) / 288230376151711744, (-72120715240365 : ℚ) / 1152921504606846976⟩, ⟨(-513652069879817 : ℚ) / 1152921504606846976, (-242967301526985 : ℚ) / 576460752303423488⟩, ⟨(-479272015820009 : ℚ) / 1152921504606846976, (-226030904753729 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.N0ReturnTrace.Q0.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0

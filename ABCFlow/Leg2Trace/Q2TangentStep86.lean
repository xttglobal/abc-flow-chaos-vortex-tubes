/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState87
import ABCFlow.Leg2Data.Q2TangentState86
import ABCFlow.Leg2Trace.Q2Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(24614408481181 : ℚ) / 1152921504606846976, (2859864711675 : ℚ) / 72057594037927936⟩, ⟨(-454074824102293 : ℚ) / 1152921504606846976, (-199276493242649 : ℚ) / 576460752303423488⟩, ⟨(-502106269921957 : ℚ) / 1152921504606846976, (-447085047460969 : ℚ) / 1152921504606846976⟩], ![⟨(17174912405729 : ℚ) / 1152921504606846976, (99772066945105 : ℚ) / 1152921504606846976⟩, ⟨(-1838613902724697 : ℚ) / 1152921504606846976, (-812638675035679 : ℚ) / 576460752303423488⟩, ⟨(-1794217247548177 : ℚ) / 1152921504606846976, (-782961148221617 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg2Trace.Q2.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

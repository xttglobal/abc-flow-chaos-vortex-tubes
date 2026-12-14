/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState54
import ABCFlow.M0QuadraticData.TangentState53
import ABCFlow.M0QuadraticTrace.Step53

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step53 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(-295929320813373 : ℚ) / 1152921504606846976, (-253492845131291 : ℚ) / 1152921504606846976⟩, ⟨(23623078698721 : ℚ) / 144115188075855872, (111689568797477 : ℚ) / 576460752303423488⟩, ⟨(-245957286946047 : ℚ) / 1152921504606846976, (-207173446756033 : ℚ) / 1152921504606846976⟩], ![⟨(1396065570945877 : ℚ) / 1152921504606846976, (1658321928357861 : ℚ) / 1152921504606846976⟩, ⟨(-130758751876653 : ℚ) / 144115188075855872, (-198225700535151 : ℚ) / 288230376151711744⟩, ⟨(1576738179649203 : ℚ) / 1152921504606846976, (901530067656679 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts M0QuadraticTrace.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState83
import ABCFlow.N0ReturnData.Q3TangentState82
import ABCFlow.N0ReturnTrace.Q3Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(24725342148339 : ℚ) / 288230376151711744, (112722625001207 : ℚ) / 1152921504606846976⟩, ⟨(-300807135699479 : ℚ) / 1152921504606846976, (-67883569886513 : ℚ) / 288230376151711744⟩, ⟨(-21256270744775 : ℚ) / 72057594037927936, (-150388849644019 : ℚ) / 576460752303423488⟩], ![⟨(291902637554547 : ℚ) / 1152921504606846976, (177517385125403 : ℚ) / 576460752303423488⟩, ⟨(-305260827035285 : ℚ) / 288230376151711744, (-281445663201579 : ℚ) / 288230376151711744⟩, ⟨(-526763675351059 : ℚ) / 576460752303423488, (-893733427919841 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.N0ReturnTrace.Q3.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

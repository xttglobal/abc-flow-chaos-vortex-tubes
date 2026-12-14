/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState119
import ABCFlow.N0ReturnData.Q3TangentState118
import ABCFlow.N0ReturnTrace.Q3Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(164834449216639 : ℚ) / 1152921504606846976, (98405369430717 : ℚ) / 576460752303423488⟩, ⟨(-2530191899739 : ℚ) / 144115188075855872, (23091383197437 : ℚ) / 1152921504606846976⟩, ⟨(-306485139089157 : ℚ) / 1152921504606846976, (-35646726541853 : ℚ) / 144115188075855872⟩], ![⟨(743502775439795 : ℚ) / 1152921504606846976, (222518261165125 : ℚ) / 288230376151711744⟩, ⟨(14505698483027 : ℚ) / 576460752303423488, (110017605647485 : ℚ) / 576460752303423488⟩, ⟨(-19915496414949 : ℚ) / 18014398509481984, (-144031617385401 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.N0ReturnTrace.Q3.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

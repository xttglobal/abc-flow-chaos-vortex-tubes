/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep5
import ABCFlow.M0QuadraticTrace.Step6

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-733737 : ℚ) / 1152921504606846976, (366869 : ℚ) / 576460752303423488⟩, ⟨(-689995 : ℚ) / 1152921504606846976, (172499 : ℚ) / 288230376151711744⟩, ⟨(-76073 : ℚ) / 144115188075855872, (608583 : ℚ) / 1152921504606846976⟩], ![⟨(-49668759 : ℚ) / 288230376151711744, (49668759 : ℚ) / 288230376151711744⟩, ⟨(-23472069 : ℚ) / 144115188075855872, (187776553 : ℚ) / 1152921504606846976⟩, ⟨(-165856343 : ℚ) / 1152921504606846976, (165856343 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨M0QuadraticTrace.state7, box7⟩

def step6 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(168810931149 : ℚ) / 576460752303423488, (115132787617 : ℚ) / 288230376151711744⟩, ⟨(1582328804027 : ℚ) / 1152921504606846976, (51944531727 : ℚ) / 36028797018963968⟩, ⟨(-1019847997543 : ℚ) / 1152921504606846976, (-460783979303 : ℚ) / 576460752303423488⟩], ![⟨(330775636075669 : ℚ) / 1152921504606846976, (43562489007813 : ℚ) / 144115188075855872⟩, ⟨(43124045836769 : ℚ) / 576460752303423488, (32602306635343 : ℚ) / 288230376151711744⟩, ⟨(102674806140041 : ℚ) / 1152921504606846976, (63980971887883 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts M0QuadraticTrace.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

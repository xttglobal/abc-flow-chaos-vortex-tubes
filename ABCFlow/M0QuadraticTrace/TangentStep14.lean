/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep13
import ABCFlow.M0QuadraticTrace.Step14

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-572263 : ℚ) / 144115188075855872, (572263 : ℚ) / 144115188075855872⟩, ⟨(-3202257 : ℚ) / 1152921504606846976, (200141 : ℚ) / 72057594037927936⟩, ⟨(-169703 : ℚ) / 144115188075855872, (1357623 : ℚ) / 1152921504606846976⟩], ![⟨(-157201949 : ℚ) / 144115188075855872, (1257615585 : ℚ) / 1152921504606846976⟩, ⟨(-880670609 : ℚ) / 1152921504606846976, (880670609 : ℚ) / 1152921504606846976⟩, ⟨(-372764221 : ℚ) / 1152921504606846976, (186382109 : ℚ) / 576460752303423488⟩]]

def state15 : QuadraticTangentState := ⟨M0QuadraticTrace.state15, box15⟩

def step14 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(-256625340771 : ℚ) / 288230376151711744, (-842143631355 : ℚ) / 1152921504606846976⟩, ⟨(580234465719 : ℚ) / 1152921504606846976, (87031126009 : ℚ) / 144115188075855872⟩, ⟨(-720818462545 : ℚ) / 576460752303423488, (-1346261912513 : ℚ) / 1152921504606846976⟩], ![⟨(152680816151101 : ℚ) / 1152921504606846976, (172922364620367 : ℚ) / 1152921504606846976⟩, ⟨(346722219445879 : ℚ) / 1152921504606846976, (93584109549483 : ℚ) / 288230376151711744⟩, ⟨(327036369545045 : ℚ) / 1152921504606846976, (44483647864979 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts M0QuadraticTrace.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

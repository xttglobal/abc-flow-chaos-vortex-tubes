/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep18
import ABCFlow.M0QuadraticTrace.Step19

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-8900079 : ℚ) / 1152921504606846976, (4450039 : ℚ) / 576460752303423488⟩, ⟨(-7241759 : ℚ) / 1152921504606846976, (7241755 : ℚ) / 1152921504606846976⟩, ⟨(-99135 : ℚ) / 72057594037927936, (99135 : ℚ) / 72057594037927936⟩], ![⟨(-2394335281 : ℚ) / 1152921504606846976, (2394335269 : ℚ) / 1152921504606846976⟩, ⟨(-1948175487 : ℚ) / 1152921504606846976, (487043871 : ℚ) / 288230376151711744⟩, ⟨(-405654161 : ℚ) / 1152921504606846976, (25353385 : ℚ) / 72057594037927936⟩]]

def state20 : QuadraticTangentState := ⟨M0QuadraticTrace.state20, box20⟩

def step19 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(-1065718996411 : ℚ) / 576460752303423488, (-467675863659 : ℚ) / 288230376151711744⟩, ⟨(81834602039 : ℚ) / 288230376151711744, (360873540081 : ℚ) / 1152921504606846976⟩, ⟨(-1106000579961 : ℚ) / 576460752303423488, (-2013612614761 : ℚ) / 1152921504606846976⟩], ![⟨(90129338310361 : ℚ) / 1152921504606846976, (50539162315549 : ℚ) / 576460752303423488⟩, ⟨(483972648086195 : ℚ) / 1152921504606846976, (511988171201251 : ℚ) / 1152921504606846976⟩, ⟨(58714282832209 : ℚ) / 144115188075855872, (62351005033313 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts M0QuadraticTrace.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

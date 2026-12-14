/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep4
import ABCFlow.M0QuadraticTrace.Step5

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-315253 : ℚ) / 576460752303423488, (315253 : ℚ) / 576460752303423488⟩, ⟨(-496165 : ℚ) / 1152921504606846976, (248083 : ℚ) / 576460752303423488⟩, ⟨(-536265 : ℚ) / 1152921504606846976, (67033 : ℚ) / 144115188075855872⟩], ![⟨(-84873899 : ℚ) / 576460752303423488, (84873899 : ℚ) / 576460752303423488⟩, ⟨(-134261969 : ℚ) / 1152921504606846976, (67130985 : ℚ) / 576460752303423488⟩, ⟨(-72638307 : ℚ) / 576460752303423488, (72638307 : ℚ) / 576460752303423488⟩]]

def state6 : QuadraticTangentState := ⟨M0QuadraticTrace.state6, box6⟩

def step5 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(229848652447 : ℚ) / 576460752303423488, (138920333827 : ℚ) / 288230376151711744⟩, ⟨(1660880973717 : ℚ) / 1152921504606846976, (1702422230727 : ℚ) / 1152921504606846976⟩, ⟨(-950402551209 : ℚ) / 1152921504606846976, (-411475133757 : ℚ) / 576460752303423488⟩], ![⟨(87068438238531 : ℚ) / 288230376151711744, (361258006589861 : ℚ) / 1152921504606846976⟩, ⟨(42615338589203 : ℚ) / 1152921504606846976, (44635094220341 : ℚ) / 576460752303423488⟩, ⟨(80336632223049 : ℚ) / 1152921504606846976, (51475110311409 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts M0QuadraticTrace.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

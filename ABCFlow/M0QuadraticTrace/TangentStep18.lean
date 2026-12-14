/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep17
import ABCFlow.M0QuadraticTrace.Step18

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-7622387 : ℚ) / 1152921504606846976, (7622385 : ℚ) / 1152921504606846976⟩, ⟨(-6126353 : ℚ) / 1152921504606846976, (6126349 : ℚ) / 1152921504606846976⟩, ⟨(-364595 : ℚ) / 288230376151711744, (364595 : ℚ) / 288230376151711744⟩], ![⟨(-2063524397 : ℚ) / 1152921504606846976, (1031762193 : ℚ) / 576460752303423488⟩, ⟨(-414440601 : ℚ) / 288230376151711744, (1657762401 : ℚ) / 1152921504606846976⟩, ⟨(-380414259 : ℚ) / 1152921504606846976, (190207129 : ℚ) / 576460752303423488⟩]]

def state19 : QuadraticTangentState := ⟨M0QuadraticTrace.state19, box19⟩

def step18 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(-467958130113 : ℚ) / 288230376151711744, (-817645602691 : ℚ) / 576460752303423488⟩, ⟨(42477516899 : ℚ) / 144115188075855872, (392255696067 : ℚ) / 1152921504606846976⟩, ⟨(-2015191869169 : ℚ) / 1152921504606846976, (-1839421720679 : ℚ) / 1152921504606846976⟩], ![⟨(49658673690477 : ℚ) / 576460752303423488, (111904598699223 : ℚ) / 1152921504606846976⟩, ⟨(456540357503329 : ℚ) / 1152921504606846976, (484483086617101 : ℚ) / 1152921504606846976⟩, ⟨(110276649798169 : ℚ) / 288230376151711744, (235070976341473 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts M0QuadraticTrace.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

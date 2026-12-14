/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep2
import ABCFlow.M0QuadraticTrace.Step3

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-104071 : ℚ) / 288230376151711744, (416285 : ℚ) / 1152921504606846976⟩, ⟨(-347639 : ℚ) / 1152921504606846976, (173819 : ℚ) / 576460752303423488⟩, ⟨(-167529 : ℚ) / 576460752303423488, (335057 : ℚ) / 1152921504606846976⟩], ![⟨(-110400921 : ℚ) / 1152921504606846976, (13800115 : ℚ) / 144115188075855872⟩, ⟨(-92577777 : ℚ) / 1152921504606846976, (23144445 : ℚ) / 288230376151711744⟩, ⟨(-89281431 : ℚ) / 1152921504606846976, (89281431 : ℚ) / 1152921504606846976⟩]]

def state4 : QuadraticTangentState := ⟨M0QuadraticTrace.state4, box4⟩

def step3 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(624334108607 : ℚ) / 1152921504606846976, (83844488647 : ℚ) / 144115188075855872⟩, ⟨(1654839335187 : ℚ) / 1152921504606846976, (859996766313 : ℚ) / 576460752303423488⟩, ⟨(-722961986863 : ℚ) / 1152921504606846976, (-546158521967 : ℚ) / 1152921504606846976⟩], ![⟨(369247731477123 : ℚ) / 1152921504606846976, (186529738683709 : ℚ) / 576460752303423488⟩, ⟨(-12557077622401 : ℚ) / 288230376151711744, (-501162617331 : ℚ) / 288230376151711744⟩, ⟨(21727955349175 : ℚ) / 576460752303423488, (60815509264271 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts M0QuadraticTrace.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep1
import ABCFlow.M0QuadraticTrace.Step2

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-141027 : ℚ) / 576460752303423488, (141027 : ℚ) / 576460752303423488⟩, ⟨(-255865 : ℚ) / 1152921504606846976, (255863 : ℚ) / 1152921504606846976⟩, ⟨(-231249 : ℚ) / 1152921504606846976, (14453 : ℚ) / 72057594037927936⟩], ![⟨(-37031359 : ℚ) / 576460752303423488, (18515679 : ℚ) / 288230376151711744⟩, ⟨(-67384943 : ℚ) / 1152921504606846976, (33692473 : ℚ) / 576460752303423488⟩, ⟨(-30460503 : ℚ) / 576460752303423488, (60921007 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨M0QuadraticTrace.state3, box3⟩

def step2 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(167640076811 : ℚ) / 288230376151711744, (700837191933 : ℚ) / 1152921504606846976⟩, ⟨(798853679255 : ℚ) / 576460752303423488, (1681630792193 : ℚ) / 1152921504606846976⟩, ⟨(-566083477515 : ℚ) / 1152921504606846976, (-187756919669 : ℚ) / 576460752303423488⟩], ![⟨(372084836609829 : ℚ) / 1152921504606846976, (374342692886233 : ℚ) / 1152921504606846976⟩, ⟨(-48966530178653 : ℚ) / 576460752303423488, (-24890015766639 : ℚ) / 576460752303423488⟩, ⟨(14066541816639 : ℚ) / 576460752303423488, (21786334513219 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts M0QuadraticTrace.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

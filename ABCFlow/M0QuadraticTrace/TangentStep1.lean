/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep0
import ABCFlow.M0QuadraticTrace.Step1

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box2 : Fin 2 → JetChecker.Box := ![![⟨(-79111 : ℚ) / 576460752303423488, (79111 : ℚ) / 576460752303423488⟩, ⟨(-39171 : ℚ) / 288230376151711744, (156683 : ℚ) / 1152921504606846976⟩, ⟨(-17329 : ℚ) / 144115188075855872, (138633 : ℚ) / 1152921504606846976⟩], ![⟨(-41044107 : ℚ) / 1152921504606846976, (41044105 : ℚ) / 1152921504606846976⟩, ⟨(-5087251 : ℚ) / 144115188075855872, (40698011 : ℚ) / 1152921504606846976⟩, ⟨(-36010269 : ℚ) / 1152921504606846976, (18005135 : ℚ) / 576460752303423488⟩]]

def state2 : QuadraticTangentState := ⟨M0QuadraticTrace.state2, box2⟩

def step1 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step1
  inputBox := box1
  outputBox := box2
  tubeBox := ![![⟨(700710800397 : ℚ) / 1152921504606846976, (361462333781 : ℚ) / 576460752303423488⟩, ⟨(190274218343 : ℚ) / 144115188075855872, (1614760571559 : ℚ) / 1152921504606846976⟩, ⟨(-388448464035 : ℚ) / 1152921504606846976, (-190874514873 : ℚ) / 1152921504606846976⟩], ![⟨(185428011904871 : ℚ) / 576460752303423488, (187058484505041 : ℚ) / 576460752303423488⟩, ⟨(-36254183671825 : ℚ) / 288230376151711744, (-97695163591399 : ℚ) / 1152921504606846976⟩, ⟨(1737836320979 : ℚ) / 144115188075855872, (440809187797 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step1_accepted : step1.check = true := by
  apply step1.check_of_parts M0QuadraticTrace.step1_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

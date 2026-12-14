/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState68
import ABCFlow.Leg4Data.Q0TangentState67
import ABCFlow.Leg4Trace.Q0Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(126826845732601 : ℚ) / 288230376151711744, (565199525516435 : ℚ) / 1152921504606846976⟩, ⟨(-68185370304823 : ℚ) / 144115188075855872, (-491521324915381 : ℚ) / 1152921504606846976⟩, ⟨(42772074614461 : ℚ) / 144115188075855872, (100940916765379 : ℚ) / 288230376151711744⟩], ![⟨(1315895996209189 : ℚ) / 576460752303423488, (2976632360848741 : ℚ) / 1152921504606846976⟩, ⟨(-3218010795313947 : ℚ) / 1152921504606846976, (-2880231049684247 : ℚ) / 1152921504606846976⟩, ⟨(135016924838627 : ℚ) / 72057594037927936, (2484022120856903 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg4Trace.Q0.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0

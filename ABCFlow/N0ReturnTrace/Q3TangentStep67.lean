/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState68
import ABCFlow.N0ReturnData.Q3TangentState67
import ABCFlow.N0ReturnTrace.Q3Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(452010182858977 : ℚ) / 1152921504606846976, (254815824613093 : ℚ) / 576460752303423488⟩, ⟨(-490693317573345 : ℚ) / 1152921504606846976, (-436814353656667 : ℚ) / 1152921504606846976⟩, ⟨(132430957008263 : ℚ) / 576460752303423488, (163752962674799 : ℚ) / 576460752303423488⟩], ![⟨(2348205381867107 : ℚ) / 1152921504606846976, (674396982758659 : ℚ) / 288230376151711744⟩, ⟨(-2958442759018719 : ℚ) / 1152921504606846976, (-653730796600937 : ℚ) / 288230376151711744⟩, ⟨(1812676547986827 : ℚ) / 1152921504606846976, (2147662830446455 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.N0ReturnTrace.Q3.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

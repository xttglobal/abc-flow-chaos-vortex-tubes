/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState61
import ABCFlow.M0QuadraticData.TangentState60
import ABCFlow.M0QuadraticTrace.Step60

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step60 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(-659230720313205 : ℚ) / 1152921504606846976, (-18932466902083 : ℚ) / 36028797018963968⟩, ⟨(59531060254065 : ℚ) / 144115188075855872, (259918196411369 : ℚ) / 576460752303423488⟩, ⟨(-304367850378355 : ℚ) / 576460752303423488, (-276426522731523 : ℚ) / 576460752303423488⟩], ![⟨(52871334914237 : ℚ) / 18014398509481984, (1860412586718939 : ℚ) / 576460752303423488⟩, ⟨(-3051439014604515 : ℚ) / 1152921504606846976, (-2726425916276661 : ℚ) / 1152921504606846976⟩, ⟨(1743155454550167 : ℚ) / 576460752303423488, (3834334180096887 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts M0QuadraticTrace.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

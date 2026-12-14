/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState77
import ABCFlow.Leg6Data.Q3TangentState76
import ABCFlow.Leg6Trace.Q3Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(-44163845866175 : ℚ) / 1152921504606846976, (-36969859401327 : ℚ) / 1152921504606846976⟩, ⟨(-74439018708767 : ℚ) / 1152921504606846976, (-8577766483679 : ℚ) / 144115188075855872⟩, ⟨(-5344353135645 : ℚ) / 1152921504606846976, (4296206239467 : ℚ) / 1152921504606846976⟩], ![⟨(-177190330834517 : ℚ) / 576460752303423488, (-142930061190011 : ℚ) / 576460752303423488⟩, ⟨(-112606740103983 : ℚ) / 144115188075855872, (-856365010577537 : ℚ) / 1152921504606846976⟩, ⟨(-100064161404097 : ℚ) / 576460752303423488, (-46554881927937 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg6Trace.Q3.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3

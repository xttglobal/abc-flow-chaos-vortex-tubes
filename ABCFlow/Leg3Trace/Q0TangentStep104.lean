/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState105
import ABCFlow.Leg3Data.Q0TangentState104
import ABCFlow.Leg3Trace.Q0Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-55034760726811 : ℚ) / 576460752303423488, (-20840442041815 : ℚ) / 288230376151711744⟩, ⟨(-78979940623351 : ℚ) / 144115188075855872, (-274083350480445 : ℚ) / 576460752303423488⟩, ⟨(-343146529303733 : ℚ) / 576460752303423488, (-149916874507201 : ℚ) / 288230376151711744⟩], ![⟨(-83918506309419 : ℚ) / 288230376151711744, (-13778126032083 : ℚ) / 72057594037927936⟩, ⟨(-2571972620361153 : ℚ) / 1152921504606846976, (-2221572079970865 : ℚ) / 1152921504606846976⟩, ⟨(-1351299578398115 : ℚ) / 576460752303423488, (-586830070714893 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg3Trace.Q0.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0

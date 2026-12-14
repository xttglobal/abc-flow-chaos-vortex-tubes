/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState106
import ABCFlow.Leg4Data.Q2TangentState105
import ABCFlow.Leg4Trace.Q2Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-140852747546829 : ℚ) / 1152921504606846976, (-55367263471003 : ℚ) / 576460752303423488⟩, ⟨(-399913132447085 : ℚ) / 576460752303423488, (-43643326667547 : ℚ) / 72057594037927936⟩, ⟨(-431368840603795 : ℚ) / 576460752303423488, (-759068528849693 : ℚ) / 1152921504606846976⟩], ![⟨(-197913594954939 : ℚ) / 576460752303423488, (-141030043357955 : ℚ) / 576460752303423488⟩, ⟨(-2791233108611955 : ℚ) / 1152921504606846976, (-1210824703893339 : ℚ) / 576460752303423488⟩, ⟨(-731769947281529 : ℚ) / 288230376151711744, (-39927984224371 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg4Trace.Q2.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2

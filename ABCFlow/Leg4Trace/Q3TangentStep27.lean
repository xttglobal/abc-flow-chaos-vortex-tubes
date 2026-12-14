/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState28
import ABCFlow.Leg4Data.Q3TangentState27
import ABCFlow.Leg4Trace.Q3Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(4925861143379 : ℚ) / 1152921504606846976, (2806702677617 : ℚ) / 576460752303423488⟩, ⟨(-1315019532677 : ℚ) / 1152921504606846976, (-1017117016285 : ℚ) / 1152921504606846976⟩, ⟨(2084628867 : ℚ) / 562949953421312, (1183209341977 : ℚ) / 288230376151711744⟩], ![⟨(-16657556193927 : ℚ) / 1152921504606846976, (-9518629115461 : ℚ) / 1152921504606846976⟩, ⟨(-44489732069843 : ℚ) / 72057594037927936, (-86199910911449 : ℚ) / 144115188075855872⟩, ⟨(-166326507649517 : ℚ) / 288230376151711744, (-645801024193593 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg4Trace.Q3.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3

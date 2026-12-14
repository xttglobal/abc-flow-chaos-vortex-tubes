/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState36
import ABCFlow.Leg7Data.Q1TangentState35
import ABCFlow.Leg7Trace.Q1Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(2187630817071 : ℚ) / 144115188075855872, (20206725035209 : ℚ) / 1152921504606846976⟩, ⟨(-9080984093673 : ℚ) / 1152921504606846976, (-7393726935623 : ℚ) / 1152921504606846976⟩, ⟨(12544015001023 : ℚ) / 1152921504606846976, (7125634351751 : ℚ) / 576460752303423488⟩], ![⟨(32013260034629 : ℚ) / 576460752303423488, (79370804057917 : ℚ) / 1152921504606846976⟩, ⟨(-108873569387929 : ℚ) / 144115188075855872, (-861753215941879 : ℚ) / 1152921504606846976⟩, ⟨(-750870070981115 : ℚ) / 1152921504606846976, (-369282264363357 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg7Trace.Q1.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1

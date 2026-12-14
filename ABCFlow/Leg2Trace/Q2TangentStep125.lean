/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState126
import ABCFlow.Leg2Data.Q2TangentState125
import ABCFlow.Leg2Trace.Q2Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(223320861502877 : ℚ) / 576460752303423488, (262197712242129 : ℚ) / 576460752303423488⟩, ⟨(80643608109709 : ℚ) / 288230376151711744, (398530545931829 : ℚ) / 1152921504606846976⟩, ⟨(-74554991284633 : ℚ) / 144115188075855872, (-519747128943225 : ℚ) / 1152921504606846976⟩], ![⟨(130941562894501 : ℚ) / 72057594037927936, (1244573605796253 : ℚ) / 576460752303423488⟩, ⟨(403247879361425 : ℚ) / 288230376151711744, (1993091726456739 : ℚ) / 1152921504606846976⟩, ⟨(-1419224934300197 : ℚ) / 576460752303423488, (-304165463356725 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg2Trace.Q2.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2

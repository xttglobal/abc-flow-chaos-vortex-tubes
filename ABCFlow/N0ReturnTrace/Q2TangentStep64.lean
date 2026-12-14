/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState65
import ABCFlow.N0ReturnData.Q2TangentState64
import ABCFlow.N0ReturnTrace.Q2Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(610046115688255 : ℚ) / 1152921504606846976, (328101545912401 : ℚ) / 576460752303423488⟩, ⟨(-622207944916191 : ℚ) / 1152921504606846976, (-582445995563703 : ℚ) / 1152921504606846976⟩, ⟨(436441535236857 : ℚ) / 1152921504606846976, (60610017021839 : ℚ) / 144115188075855872⟩], ![⟨(1641654557815501 : ℚ) / 576460752303423488, (3568568538069875 : ℚ) / 1152921504606846976⟩, ⟨(-236594278257613 : ℚ) / 72057594037927936, (-881063632309539 : ℚ) / 288230376151711744⟩, ⟨(1349809485655223 : ℚ) / 576460752303423488, (11510639159259 : ℚ) / 4503599627370496⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.N0ReturnTrace.Q2.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState55
import ABCFlow.N0ReturnData.Q2TangentState54
import ABCFlow.N0ReturnTrace.Q2Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(335697838031983 : ℚ) / 1152921504606846976, (387738029803799 : ℚ) / 1152921504606846976⟩, ⟨(-631373644937 : ℚ) / 2251799813685248, (-68664119138885 : ℚ) / 288230376151711744⟩, ⟨(31607848592335 : ℚ) / 144115188075855872, (294285569191661 : ℚ) / 1152921504606846976⟩], ![⟨(456854190501893 : ℚ) / 288230376151711744, (530515875766749 : ℚ) / 288230376151711744⟩, ⟨(-277397377605187 : ℚ) / 144115188075855872, (-7627175221565 : ℚ) / 4503599627370496⟩, ⟨(37147633135685 : ℚ) / 36028797018963968, (2865489574433 : ℚ) / 2251799813685248⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.N0ReturnTrace.Q2.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

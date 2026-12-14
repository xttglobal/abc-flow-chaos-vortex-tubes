/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState89
import ABCFlow.N0ReturnData.Q3TangentState88
import ABCFlow.N0ReturnTrace.Q3Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-27137279477227 : ℚ) / 1152921504606846976, (1969593548357 : ℚ) / 1152921504606846976⟩, ⟨(-632711757298255 : ℚ) / 1152921504606846976, (-554704800109379 : ℚ) / 1152921504606846976⟩, ⟨(-678507892772313 : ℚ) / 1152921504606846976, (-604191133203331 : ℚ) / 1152921504606846976⟩], ![⟨(-83402748403015 : ℚ) / 576460752303423488, (-66509725554043 : ℚ) / 1152921504606846976⟩, ⟨(-2355399887673813 : ℚ) / 1152921504606846976, (-517581440509469 : ℚ) / 288230376151711744⟩, ⟨(-2317774209920577 : ℚ) / 1152921504606846976, (-254021221762997 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.N0ReturnTrace.Q3.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

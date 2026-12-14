/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState74
import ABCFlow.M0QuadraticData.TangentState73
import ABCFlow.M0QuadraticTrace.Step73

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step73 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(-483715395073455 : ℚ) / 1152921504606846976, (-477845005408681 : ℚ) / 1152921504606846976⟩, ⟨(4935928955935 : ℚ) / 18014398509481984, (80333157326261 : ℚ) / 288230376151711744⟩, ⟨(-59402343375697 : ℚ) / 144115188075855872, (-469611751608693 : ℚ) / 1152921504606846976⟩], ![⟨(2569038248955205 : ℚ) / 1152921504606846976, (2595304886317157 : ℚ) / 1152921504606846976⟩, ⟨(-264131044166313 : ℚ) / 144115188075855872, (-65514308000391 : ℚ) / 36028797018963968⟩, ⟨(2860195937803991 : ℚ) / 1152921504606846976, (2884958997336415 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts M0QuadraticTrace.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

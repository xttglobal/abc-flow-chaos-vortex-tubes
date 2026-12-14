/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState65
import ABCFlow.M0QuadraticData.TangentState64
import ABCFlow.M0QuadraticTrace.Step64

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step64 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(-332281446310429 : ℚ) / 576460752303423488, (-624961669945843 : ℚ) / 1152921504606846976⟩, ⟨(471765078027863 : ℚ) / 1152921504606846976, (64071933160399 : ℚ) / 144115188075855872⟩, ⟨(-635339839407611 : ℚ) / 1152921504606846976, (-602869463338923 : ℚ) / 1152921504606846976⟩], ![⟨(3453790577993427 : ℚ) / 1152921504606846976, (115698705847125 : ℚ) / 36028797018963968⟩, ⟨(-1556613217852901 : ℚ) / 576460752303423488, (-2909422335591429 : ℚ) / 1152921504606846976⟩, ⟨(1851266806732001 : ℚ) / 576460752303423488, (1960196281604857 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts M0QuadraticTrace.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

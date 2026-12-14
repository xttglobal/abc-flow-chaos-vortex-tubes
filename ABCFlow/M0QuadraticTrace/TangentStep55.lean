/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState56
import ABCFlow.M0QuadraticData.TangentState55
import ABCFlow.M0QuadraticTrace.Step55

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step55 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step55
  inputBox := box55
  outputBox := box56
  tubeBox := ![![⟨(-395205376176121 : ℚ) / 1152921504606846976, (-342166612084841 : ℚ) / 1152921504606846976⟩, ⟨(32615161807241 : ℚ) / 144115188075855872, (152171467811117 : ℚ) / 576460752303423488⟩, ⟨(-84805650287097 : ℚ) / 288230376151711744, (-288928504174185 : ℚ) / 1152921504606846976⟩], ![⟨(1894712180797093 : ℚ) / 1152921504606846976, (2225035550249629 : ℚ) / 1152921504606846976⟩, ⟨(-796209712933881 : ℚ) / 576460752303423488, (-1278825504710719 : ℚ) / 1152921504606846976⟩, ⟨(2018011107962499 : ℚ) / 1152921504606846976, (145064916281099 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step55_accepted : step55.check = true := by
  apply step55.check_of_parts M0QuadraticTrace.step55_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

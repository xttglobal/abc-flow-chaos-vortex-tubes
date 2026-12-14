/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState66
import ABCFlow.M0QuadraticData.TangentState65
import ABCFlow.M0QuadraticTrace.Step65

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step65 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(-19751205242469 : ℚ) / 36028797018963968, (-579459061269571 : ℚ) / 1152921504606846976⟩, ⟨(424201650659417 : ℚ) / 1152921504606846976, (239031450568607 : ℚ) / 576460752303423488⟩, ⟨(-609584945917413 : ℚ) / 1152921504606846976, (-563013499837801 : ℚ) / 1152921504606846976⟩], ![⟨(24841753927597 : ℚ) / 9007199254740992, (3497609155230089 : ℚ) / 1152921504606846976⟩, ⟨(-2943734337055931 : ℚ) / 1152921504606846976, (-2667505679294763 : ℚ) / 1152921504606846976⟩, ⟨(215592756996457 : ℚ) / 72057594037927936, (117018093497011 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts M0QuadraticTrace.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

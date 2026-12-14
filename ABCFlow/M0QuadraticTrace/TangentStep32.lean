/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState33
import ABCFlow.M0QuadraticData.TangentState32
import ABCFlow.M0QuadraticTrace.Step32

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step32 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(-11704698721879 : ℚ) / 1152921504606846976, (-10154266167487 : ℚ) / 1152921504606846976⟩, ⟨(1824064280223 : ℚ) / 576460752303423488, (2269870701191 : ℚ) / 576460752303423488⟩, ⟨(-8711053905451 : ℚ) / 1152921504606846976, (-3852475206487 : ℚ) / 576460752303423488⟩], ![⟨(35018446248365 : ℚ) / 576460752303423488, (76856784965951 : ℚ) / 1152921504606846976⟩, ⟨(719816635581817 : ℚ) / 1152921504606846976, (724579897274525 : ℚ) / 1152921504606846976⟩, ⟨(190756177004365 : ℚ) / 288230376151711744, (776213863443749 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts M0QuadraticTrace.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

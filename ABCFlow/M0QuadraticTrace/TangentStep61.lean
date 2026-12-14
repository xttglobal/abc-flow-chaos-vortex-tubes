/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState62
import ABCFlow.M0QuadraticData.TangentState61
import ABCFlow.M0QuadraticTrace.Step61

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step61 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(-85532631673619 : ℚ) / 144115188075855872, (-641468043961675 : ℚ) / 1152921504606846976⟩, ⟨(126052024636617 : ℚ) / 288230376151711744, (538534425065103 : ℚ) / 1152921504606846976⟩, ⟨(-160035050918799 : ℚ) / 288230376151711744, (-296496481389869 : ℚ) / 576460752303423488⟩], ![⟨(3584209338389847 : ℚ) / 1152921504606846976, (3852640605752059 : ℚ) / 1152921504606846976⟩, ⟨(-1599561218991007 : ℚ) / 576460752303423488, (-2933499370003241 : ℚ) / 1152921504606846976⟩, ⟨(57950338887663 : ℚ) / 18014398509481984, (999815014601231 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts M0QuadraticTrace.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

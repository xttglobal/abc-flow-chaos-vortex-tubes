/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState66
import ABCFlow.Leg6Data.Q1TangentState65
import ABCFlow.Leg6Trace.Q1Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(-32436073838483 : ℚ) / 288230376151711744, (-123689013821813 : ℚ) / 1152921504606846976⟩, ⟨(-158803989383275 : ℚ) / 1152921504606846976, (-153732408176009 : ℚ) / 1152921504606846976⟩, ⟨(28776136378841 : ℚ) / 288230376151711744, (117744775320999 : ℚ) / 1152921504606846976⟩], ![⟨(-35720698736847 : ℚ) / 36028797018963968, (-1081023455320995 : ℚ) / 1152921504606846976⟩, ⟨(-1603067410828573 : ℚ) / 1152921504606846976, (-192693057142569 : ℚ) / 144115188075855872⟩, ⟨(1128419016959705 : ℚ) / 1152921504606846976, (1172984716140917 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg6Trace.Q1.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1

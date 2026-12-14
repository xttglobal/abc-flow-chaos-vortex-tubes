/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState3
import ABCFlow.N0ReturnTrace.Q2TangentStep1
import ABCFlow.N0ReturnTrace.Q2Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-780564631437 : ℚ) / 1152921504606846976, (-373223958045 : ℚ) / 576460752303423488⟩, ⟨(-1993204342667 : ℚ) / 1152921504606846976, (-237520617431 : ℚ) / 144115188075855872⟩, ⟨(448413636421 : ℚ) / 1152921504606846976, (675781789757 : ℚ) / 1152921504606846976⟩], ![⟨(-378958484048185 : ℚ) / 1152921504606846976, (-376929181010375 : ℚ) / 1152921504606846976⟩, ⟨(18738833904917 : ℚ) / 576460752303423488, (21516074967503 : ℚ) / 288230376151711744⟩, ⟨(-19614440164287 : ℚ) / 576460752303423488, (-6301312958969 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.N0ReturnTrace.Q2.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2

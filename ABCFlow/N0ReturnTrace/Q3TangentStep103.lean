/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState104
import ABCFlow.N0ReturnData.Q3TangentState103
import ABCFlow.N0ReturnTrace.Q3Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-37374628106029 : ℚ) / 288230376151711744, (-29722464563895 : ℚ) / 288230376151711744⟩, ⟨(-395787266243783 : ℚ) / 576460752303423488, (-345873553777351 : ℚ) / 576460752303423488⟩, ⟨(-213915667784151 : ℚ) / 288230376151711744, (-47076618606601 : ℚ) / 72057594037927936⟩], ![⟨(-108488178045223 : ℚ) / 288230376151711744, (-156951996820249 : ℚ) / 576460752303423488⟩, ⟨(-2888537110871589 : ℚ) / 1152921504606846976, (-157103165137053 : ℚ) / 72057594037927936⟩, ⟨(-3022814796920049 : ℚ) / 1152921504606846976, (-41323622729021 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.N0ReturnTrace.Q3.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3

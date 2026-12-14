/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep10
import ABCFlow.M0QuadraticTrace.Step11

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-2653741 : ℚ) / 1152921504606846976, (663435 : ℚ) / 288230376151711744⟩, ⟨(-1963417 : ℚ) / 1152921504606846976, (245427 : ℚ) / 144115188075855872⟩, ⟨(-652443 : ℚ) / 576460752303423488, (652443 : ℚ) / 576460752303423488⟩], ![⟨(-91160783 : ℚ) / 144115188075855872, (729286261 : ℚ) / 1152921504606846976⟩, ⟨(-33821245 : ℚ) / 72057594037927936, (541139921 : ℚ) / 1152921504606846976⟩, ⟨(-180235585 : ℚ) / 576460752303423488, (180235583 : ℚ) / 576460752303423488⟩]]

def state12 : QuadraticTangentState := ⟨M0QuadraticTrace.state12, box12⟩

def step11 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(-30334070995 : ℚ) / 72057594037927936, (-154179039993 : ℚ) / 576460752303423488⟩, ⟨(927181772339 : ℚ) / 1152921504606846976, (1070629282999 : ℚ) / 1152921504606846976⟩, ⟨(-75624549149 : ℚ) / 72057594037927936, (-581202713081 : ℚ) / 576460752303423488⟩], ![⟨(213221147606397 : ℚ) / 1152921504606846976, (7439331092853 : ℚ) / 36028797018963968⟩, ⟨(131029569044381 : ℚ) / 576460752303423488, (146040668322753 : ℚ) / 576460752303423488⟩, ⟨(240717907707659 : ℚ) / 1152921504606846976, (135031214341861 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts M0QuadraticTrace.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

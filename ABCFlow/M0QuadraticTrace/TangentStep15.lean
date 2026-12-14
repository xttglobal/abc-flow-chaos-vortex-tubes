/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep14
import ABCFlow.M0QuadraticTrace.Step15

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-5212793 : ℚ) / 1152921504606846976, (651599 : ℚ) / 144115188075855872⟩, ⟨(-3752939 : ℚ) / 1152921504606846976, (3752937 : ℚ) / 1152921504606846976⟩, ⟨(-1342045 : ℚ) / 1152921504606846976, (1342045 : ℚ) / 1152921504606846976⟩], ![⟨(-357306321 : ℚ) / 288230376151711744, (357306319 : ℚ) / 288230376151711744⟩, ⟨(-514646629 : ℚ) / 576460752303423488, (1029293257 : ℚ) / 1152921504606846976⟩, ⟨(-182851517 : ℚ) / 576460752303423488, (45712879 : ℚ) / 144115188075855872⟩]]

def state16 : QuadraticTangentState := ⟨M0QuadraticTrace.state16, box16⟩

def step15 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(-1217717982043 : ℚ) / 1152921504606846976, (-513042596461 : ℚ) / 576460752303423488⟩, ⟨(494275160997 : ℚ) / 1152921504606846976, (596039622751 : ℚ) / 1152921504606846976⟩, ⟨(-388720905867 : ℚ) / 288230376151711744, (-1440639952783 : ℚ) / 1152921504606846976⟩], ![⟨(136568922536923 : ℚ) / 1152921504606846976, (154811266124817 : ℚ) / 1152921504606846976⟩, ⟨(374148405219035 : ℚ) / 1152921504606846976, (100430664906767 : ℚ) / 288230376151711744⟩, ⟨(177777993451895 : ℚ) / 576460752303423488, (384310213117939 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts M0QuadraticTrace.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

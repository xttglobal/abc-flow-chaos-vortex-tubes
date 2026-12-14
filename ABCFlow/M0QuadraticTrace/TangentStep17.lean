/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.TangentStep16
import ABCFlow.M0QuadraticTrace.Step17

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-3307017 : ℚ) / 576460752303423488, (3307017 : ℚ) / 576460752303423488⟩, ⟨(-5189429 : ℚ) / 1152921504606846976, (2594713 : ℚ) / 576460752303423488⟩, ⟨(-1380311 : ℚ) / 1152921504606846976, (1380311 : ℚ) / 1152921504606846976⟩], ![⟨(-900060025 : ℚ) / 576460752303423488, (225015005 : ℚ) / 144115188075855872⟩, ⟨(-1411594515 : ℚ) / 1152921504606846976, (88224657 : ℚ) / 72057594037927936⟩, ⟨(-366449943 : ℚ) / 1152921504606846976, (366449941 : ℚ) / 1152921504606846976⟩]]

def state18 : QuadraticTangentState := ⟨M0QuadraticTrace.state18, box18⟩

def step17 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(-409046552875 : ℚ) / 288230376151711744, (-1418917164725 : ℚ) / 1152921504606846976⟩, ⟨(372909008643 : ℚ) / 1152921504606846976, (221423786743 : ℚ) / 576460752303423488⟩, ⟨(-920410282607 : ℚ) / 576460752303423488, (-843225028943 : ℚ) / 576460752303423488⟩], ![⟨(110023909590943 : ℚ) / 1152921504606846976, (15548628348881 : ℚ) / 144115188075855872⟩, ⟨(107254095862467 : ℚ) / 288230376151711744, (114218833717591 : ℚ) / 288230376151711744⟩, ⟨(206266301995023 : ℚ) / 576460752303423488, (220731601643619 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts M0QuadraticTrace.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace

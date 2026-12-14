/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State66
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-108728909835 : ℚ) / 1152921504606846976, (27182227147 : ℚ) / 288230376151711744⟩, ⟨(-93590607319 : ℚ) / 1152921504606846976, (46795303657 : ℚ) / 576460752303423488⟩, ⟨(-20042863905 : ℚ) / 288230376151711744, (80171455621 : ℚ) / 1152921504606846976⟩], ![⟨(-364679591005 : ℚ) / 144115188075855872, (11396237211 : ℚ) / 4503599627370496⟩, ⟨(-838201930799 : ℚ) / 1152921504606846976, (838201930797 : ℚ) / 1152921504606846976⟩, ⟨(-178159929509 : ℚ) / 288230376151711744, (44539982377 : ℚ) / 72057594037927936⟩]]

def state66 : QuadraticTangentState := ⟨M0QuadraticTrace.state66, box66⟩

end ABCFlow.M0QuadraticTangentTrace

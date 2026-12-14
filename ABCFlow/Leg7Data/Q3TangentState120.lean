/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-2745860385735 : ℚ) / 1152921504606846976, (686465096355 : ℚ) / 288230376151711744⟩, ⟨(-362217939609 : ℚ) / 288230376151711744, (362217939613 : ℚ) / 288230376151711744⟩, ⟨(-288955209153 : ℚ) / 576460752303423488, (72238802289 : ℚ) / 144115188075855872⟩], ![⟨(-17689052259655 : ℚ) / 1152921504606846976, (17689052260571 : ℚ) / 1152921504606846976⟩, ⟨(-9128812658461 : ℚ) / 1152921504606846976, (9128812658529 : ℚ) / 1152921504606846976⟩, ⟨(-3583668624737 : ℚ) / 1152921504606846976, (3583668624789 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state120, box120⟩

end ABCFlow.Leg7Tangent.Q3

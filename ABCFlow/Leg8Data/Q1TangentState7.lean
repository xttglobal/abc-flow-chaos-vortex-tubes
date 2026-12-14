/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-30659 : ℚ) / 576460752303423488, (61317 : ℚ) / 1152921504606846976⟩, ⟨(-57615 : ℚ) / 1152921504606846976, (57615 : ℚ) / 1152921504606846976⟩, ⟨(-6319 : ℚ) / 144115188075855872, (6319 : ℚ) / 144115188075855872⟩], ![⟨(-6635877 : ℚ) / 576460752303423488, (13271753 : ℚ) / 1152921504606846976⟩, ⟨(-12539495 : ℚ) / 1152921504606846976, (1567437 : ℚ) / 144115188075855872⟩, ⟨(-11019747 : ℚ) / 1152921504606846976, (2754937 : ℚ) / 288230376151711744⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state7, box7⟩

end ABCFlow.Leg8Tangent.Q1

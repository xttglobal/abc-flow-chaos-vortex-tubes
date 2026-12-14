/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State123
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box123 : Fin 2 → JetChecker.Box := ![![⟨(-4427408911829 : ℚ) / 1152921504606846976, (1106852227235 : ℚ) / 288230376151711744⟩, ⟨(-1362557227661 : ℚ) / 1152921504606846976, (1362557227633 : ℚ) / 1152921504606846976⟩, ⟨(-3950701951 : ℚ) / 9007199254740992, (31605615607 : ℚ) / 72057594037927936⟩], ![⟨(-7070409669501 : ℚ) / 288230376151711744, (28281638678263 : ℚ) / 1152921504606846976⟩, ⟨(-8540541304605 : ℚ) / 1152921504606846976, (4270270652313 : ℚ) / 576460752303423488⟩, ⟨(-390200041537 : ℚ) / 144115188075855872, (390200041539 : ℚ) / 144115188075855872⟩]]

def state123 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state123, box123⟩

end ABCFlow.Leg7Tangent.Q1

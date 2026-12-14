/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-799941511 : ℚ) / 576460752303423488, (399971159 : ℚ) / 288230376151711744⟩, ⟨(-518808057 : ℚ) / 1152921504606846976, (259404037 : ℚ) / 576460752303423488⟩, ⟨(-219401485 : ℚ) / 576460752303423488, (54850371 : ℚ) / 144115188075855872⟩], ![⟨(-1391068659 : ℚ) / 18014398509481984, (89028395849 : ℚ) / 1152921504606846976⟩, ⟨(-3329518201 : ℚ) / 576460752303423488, (3329518207 : ℚ) / 576460752303423488⟩, ⟨(-2492114827 : ℚ) / 576460752303423488, (2492114827 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state55, box55⟩

end ABCFlow.Leg7Tangent.Q2

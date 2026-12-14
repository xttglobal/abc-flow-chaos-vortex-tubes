/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State79
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box79 : Fin 2 → JetChecker.Box := ![![⟨(-48047057275 : ℚ) / 576460752303423488, (96094113567 : ℚ) / 1152921504606846976⟩, ⟨(-26741173519 : ℚ) / 576460752303423488, (3342646689 : ℚ) / 72057594037927936⟩, ⟨(-37986408531 : ℚ) / 576460752303423488, (2374150533 : ℚ) / 36028797018963968⟩], ![⟨(-391779426613 : ℚ) / 576460752303423488, (195889713319 : ℚ) / 288230376151711744⟩, ⟨(-204507862403 : ℚ) / 576460752303423488, (204507862405 : ℚ) / 576460752303423488⟩, ⟨(-578844897571 : ℚ) / 1152921504606846976, (578844897583 : ℚ) / 1152921504606846976⟩]]

def state79 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state79, box79⟩

end ABCFlow.Leg7Tangent.Q0

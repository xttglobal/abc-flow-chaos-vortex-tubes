/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State49
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box49 : Fin 2 → JetChecker.Box := ![![⟨(-37109721 : ℚ) / 144115188075855872, (74219527 : ℚ) / 288230376151711744⟩, ⟨(-15897651 : ℚ) / 288230376151711744, (15897651 : ℚ) / 288230376151711744⟩, ⟨(-3396765 : ℚ) / 72057594037927936, (27174121 : ℚ) / 576460752303423488⟩], ![⟨(-7514760417 : ℚ) / 288230376151711744, (939345063 : ℚ) / 36028797018963968⟩, ⟨(-1855625497 : ℚ) / 1152921504606846976, (1855625503 : ℚ) / 1152921504606846976⟩, ⟨(-1079818449 : ℚ) / 1152921504606846976, (1079818449 : ℚ) / 1152921504606846976⟩]]

def state49 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state49, box49⟩

end ABCFlow.Leg3Tangent.Q1

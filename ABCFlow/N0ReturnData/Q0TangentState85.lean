/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State85
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box85 : Fin 2 → JetChecker.Box := ![![⟨(-212892474619 : ℚ) / 1152921504606846976, (106446237269 : ℚ) / 576460752303423488⟩, ⟨(-36532340667 : ℚ) / 576460752303423488, (9133085167 : ℚ) / 144115188075855872⟩, ⟨(-29392203241 : ℚ) / 576460752303423488, (14696101619 : ℚ) / 288230376151711744⟩], ![⟨(-862986884311 : ℚ) / 576460752303423488, (6742085035 : ℚ) / 4503599627370496⟩, ⟨(-282465388125 : ℚ) / 576460752303423488, (564930776249 : ℚ) / 1152921504606846976⟩, ⟨(-28378079581 : ℚ) / 72057594037927936, (113512318325 : ℚ) / 288230376151711744⟩]]

def state85 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state85, box85⟩

end ABCFlow.N0ReturnTangent.Q0

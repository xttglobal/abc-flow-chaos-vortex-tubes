/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-3794543532281 : ℚ) / 576460752303423488, (3794543533817 : ℚ) / 576460752303423488⟩, ⟨(-1124544759463 : ℚ) / 1152921504606846976, (562272379729 : ℚ) / 576460752303423488⟩, ⟨(-89623294005 : ℚ) / 288230376151711744, (179246588009 : ℚ) / 576460752303423488⟩], ![⟨(-48497476796207 : ℚ) / 1152921504606846976, (48497476799153 : ℚ) / 1152921504606846976⟩, ⟨(-1762439110019 : ℚ) / 288230376151711744, (1762439110031 : ℚ) / 288230376151711744⟩, ⟨(-2213074453387 : ℚ) / 1152921504606846976, (2213074453417 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state127, box127⟩

end ABCFlow.Leg7Tangent.Q2

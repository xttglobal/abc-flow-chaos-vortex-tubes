/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State80
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box80 : Fin 2 → JetChecker.Box := ![![⟨(-23163160003 : ℚ) / 288230376151711744, (46326320183 : ℚ) / 576460752303423488⟩, ⟨(-20683861203 : ℚ) / 576460752303423488, (41367722419 : ℚ) / 1152921504606846976⟩, ⟨(-63783027031 : ℚ) / 1152921504606846976, (15945756755 : ℚ) / 288230376151711744⟩], ![⟨(-761295916971 : ℚ) / 1152921504606846976, (761295917433 : ℚ) / 1152921504606846976⟩, ⟨(-160554577615 : ℚ) / 576460752303423488, (160554577613 : ℚ) / 576460752303423488⟩, ⟨(-493919590675 : ℚ) / 1152921504606846976, (493919590689 : ℚ) / 1152921504606846976⟩]]

def state80 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state80, box80⟩

end ABCFlow.N0ReturnTangent.Q1

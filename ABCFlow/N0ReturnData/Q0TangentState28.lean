/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State28
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box28 : Fin 2 → JetChecker.Box := ![![⟨(-778747 : ℚ) / 288230376151711744, (3114989 : ℚ) / 1152921504606846976⟩, ⟨(-1141579 : ℚ) / 576460752303423488, (2283155 : ℚ) / 1152921504606846976⟩, ⟨(-125003 : ℚ) / 288230376151711744, (500011 : ℚ) / 1152921504606846976⟩], ![⟨(-656801691 : ℚ) / 1152921504606846976, (656801695 : ℚ) / 1152921504606846976⟩, ⟨(-469289005 : ℚ) / 1152921504606846976, (29330563 : ℚ) / 72057594037927936⟩, ⟨(-83157187 : ℚ) / 1152921504606846976, (41578593 : ℚ) / 576460752303423488⟩]]

def state28 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state28, box28⟩

end ABCFlow.N0ReturnTangent.Q0

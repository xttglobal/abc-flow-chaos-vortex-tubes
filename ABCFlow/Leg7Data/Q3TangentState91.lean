/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-75076970227 : ℚ) / 144115188075855872, (600615761103 : ℚ) / 1152921504606846976⟩, ⟨(-55734449959 : ℚ) / 576460752303423488, (27867224981 : ℚ) / 288230376151711744⟩, ⟨(-64087287317 : ℚ) / 1152921504606846976, (64087287315 : ℚ) / 1152921504606846976⟩], ![⟨(-4771059953185 : ℚ) / 1152921504606846976, (4771059955747 : ℚ) / 1152921504606846976⟩, ⟨(-212519080619 : ℚ) / 288230376151711744, (212519080615 : ℚ) / 288230376151711744⟩, ⟨(-487234484409 : ℚ) / 1152921504606846976, (487234484421 : ℚ) / 1152921504606846976⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state91, box91⟩

end ABCFlow.Leg7Tangent.Q3

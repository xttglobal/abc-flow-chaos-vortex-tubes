/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-276244828013 : ℚ) / 576460752303423488, (552489657591 : ℚ) / 1152921504606846976⟩, ⟨(-670775585205 : ℚ) / 1152921504606846976, (670775585203 : ℚ) / 1152921504606846976⟩, ⟨(-591007732987 : ℚ) / 1152921504606846976, (73875966623 : ℚ) / 144115188075855872⟩], ![⟨(-1945911926197 : ℚ) / 576460752303423488, (972955963513 : ℚ) / 288230376151711744⟩, ⟨(-2149533939519 : ℚ) / 576460752303423488, (2149533939513 : ℚ) / 576460752303423488⟩, ⟨(-3663064780881 : ℚ) / 1152921504606846976, (3663064780935 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state113, box113⟩

end ABCFlow.Leg7Tangent.Q2

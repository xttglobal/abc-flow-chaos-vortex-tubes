/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State94
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box94 : Fin 2 → JetChecker.Box := ![![⟨(-159427453329 : ℚ) / 288230376151711744, (79713726871 : ℚ) / 144115188075855872⟩, ⟨(-4825294729 : ℚ) / 72057594037927936, (77204715679 : ℚ) / 1152921504606846976⟩, ⟨(-54160925389 : ℚ) / 1152921504606846976, (54160925379 : ℚ) / 1152921504606846976⟩], ![⟨(-5133817614835 : ℚ) / 1152921504606846976, (5133817617085 : ℚ) / 1152921504606846976⟩, ⟨(-588254622547 : ℚ) / 1152921504606846976, (588254622535 : ℚ) / 1152921504606846976⟩, ⟨(-102087734805 : ℚ) / 288230376151711744, (204175469615 : ℚ) / 576460752303423488⟩]]

def state94 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state94, box94⟩

end ABCFlow.N0ReturnTangent.Q1

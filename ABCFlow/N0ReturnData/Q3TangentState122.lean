/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-1577878700387 : ℚ) / 576460752303423488, (98617418785 : ℚ) / 36028797018963968⟩, ⟨(-967838593879 : ℚ) / 1152921504606846976, (967838593879 : ℚ) / 1152921504606846976⟩, ⟨(-323663098209 : ℚ) / 1152921504606846976, (323663098205 : ℚ) / 1152921504606846976⟩], ![⟨(-5139762649669 : ℚ) / 288230376151711744, (20559050597613 : ℚ) / 1152921504606846976⟩, ⟨(-6183877653535 : ℚ) / 1152921504606846976, (6183877653527 : ℚ) / 1152921504606846976⟩, ⟨(-2035630446041 : ℚ) / 1152921504606846976, (1017815223019 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state122, box122⟩

end ABCFlow.N0ReturnTangent.Q3

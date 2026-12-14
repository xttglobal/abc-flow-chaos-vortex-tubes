/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State114
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box114 : Fin 2 → JetChecker.Box := ![![⟨(-637783720767 : ℚ) / 1152921504606846976, (318891859703 : ℚ) / 576460752303423488⟩, ⟨(-197659673277 : ℚ) / 288230376151711744, (395319346545 : ℚ) / 576460752303423488⟩, ⟨(-629040279865 : ℚ) / 1152921504606846976, (629040279837 : ℚ) / 1152921504606846976⟩], ![⟨(-547971907867 : ℚ) / 144115188075855872, (2191887631507 : ℚ) / 576460752303423488⟩, ⟨(-5017916937065 : ℚ) / 1152921504606846976, (1254479234267 : ℚ) / 288230376151711744⟩, ⟨(-121336393509 : ℚ) / 36028797018963968, (970691148083 : ℚ) / 288230376151711744⟩]]

def state114 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state114, box114⟩

end ABCFlow.Leg7Tangent.Q0

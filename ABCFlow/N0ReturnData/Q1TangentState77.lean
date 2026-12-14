/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-14406170647 : ℚ) / 288230376151711744, (28812341455 : ℚ) / 576460752303423488⟩, ⟨(-36881352897 : ℚ) / 1152921504606846976, (2305084557 : ℚ) / 72057594037927936⟩, ⟨(-2999380443 : ℚ) / 72057594037927936, (47990087081 : ℚ) / 1152921504606846976⟩], ![⟨(-486018997993 : ℚ) / 1152921504606846976, (486018998411 : ℚ) / 1152921504606846976⟩, ⟨(-143511769521 : ℚ) / 576460752303423488, (287023539043 : ℚ) / 1152921504606846976⟩, ⟨(-185903252241 : ℚ) / 576460752303423488, (371806504493 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state77, box77⟩

end ABCFlow.N0ReturnTangent.Q1

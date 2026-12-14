/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-642731213623 : ℚ) / 1152921504606846976, (160682802073 : ℚ) / 288230376151711744⟩, ⟨(-41556355567 : ℚ) / 576460752303423488, (83112711139 : ℚ) / 1152921504606846976⟩, ⟨(-13674280007 : ℚ) / 288230376151711744, (27348560013 : ℚ) / 576460752303423488⟩], ![⟨(-343262125393 : ℚ) / 72057594037927936, (1373048502427 : ℚ) / 288230376151711744⟩, ⟨(-672186397603 : ℚ) / 1152921504606846976, (84023299701 : ℚ) / 144115188075855872⟩, ⟨(-13706519661 : ℚ) / 36028797018963968, (109652157287 : ℚ) / 288230376151711744⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state95, box95⟩

end ABCFlow.Leg4Tangent.Q3

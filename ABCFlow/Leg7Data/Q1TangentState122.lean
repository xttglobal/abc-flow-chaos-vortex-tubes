/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-238862555037 : ℚ) / 72057594037927936, (3821800877979 : ℚ) / 1152921504606846976⟩, ⟨(-1416763792393 : ℚ) / 1152921504606846976, (1416763792363 : ℚ) / 1152921504606846976⟩, ⟨(-267810234253 : ℚ) / 576460752303423488, (535620468489 : ℚ) / 1152921504606846976⟩], ![⟨(-1527202825607 : ℚ) / 72057594037927936, (24435245209949 : ℚ) / 1152921504606846976⟩, ⟨(-4442001285371 : ℚ) / 576460752303423488, (8884002570765 : ℚ) / 1152921504606846976⟩, ⟨(-3307214856563 : ℚ) / 1152921504606846976, (826803714145 : ℚ) / 288230376151711744⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state122, box122⟩

end ABCFlow.Leg7Tangent.Q1

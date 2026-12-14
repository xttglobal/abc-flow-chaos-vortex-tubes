/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State128
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box128 : Fin 2 → JetChecker.Box := ![![⟨(-1445869336659 : ℚ) / 288230376151711744, (5783477343089 : ℚ) / 1152921504606846976⟩, ⟨(-782656799003 : ℚ) / 1152921504606846976, (195664199751 : ℚ) / 288230376151711744⟩, ⟨(-6981811811 : ℚ) / 36028797018963968, (111708988975 : ℚ) / 576460752303423488⟩], ![⟨(-39463397183573 : ℚ) / 1152921504606846976, (39463397185829 : ℚ) / 1152921504606846976⟩, ⟨(-5222297932957 : ℚ) / 1152921504606846976, (1305574483239 : ℚ) / 288230376151711744⟩, ⟨(-732392889737 : ℚ) / 576460752303423488, (91549111217 : ℚ) / 72057594037927936⟩]]

def state128 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state128, box128⟩

end ABCFlow.Leg4Tangent.Q3

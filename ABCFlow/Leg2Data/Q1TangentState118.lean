/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1384576157155 : ℚ) / 1152921504606846976, (1384576156609 : ℚ) / 1152921504606846976⟩, ⟨(-53762485979 : ℚ) / 72057594037927936, (860199775679 : ℚ) / 1152921504606846976⟩, ⟨(-20492934215 : ℚ) / 72057594037927936, (163943473727 : ℚ) / 576460752303423488⟩], ![⟨(-9824212200333 : ℚ) / 1152921504606846976, (9824212199981 : ℚ) / 1152921504606846976⟩, ⟨(-1486180672501 : ℚ) / 288230376151711744, (2972361344997 : ℚ) / 576460752303423488⟩, ⟨(-2227622027829 : ℚ) / 1152921504606846976, (2227622027833 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state118, box118⟩

end ABCFlow.Leg2Tangent.Q1

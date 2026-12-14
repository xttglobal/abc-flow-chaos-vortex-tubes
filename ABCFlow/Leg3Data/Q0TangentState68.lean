/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-1388714313 : ℚ) / 144115188075855872, (11109714119 : ℚ) / 1152921504606846976⟩, ⟨(-3479363571 : ℚ) / 288230376151711744, (13917454279 : ℚ) / 1152921504606846976⟩, ⟨(-12704987497 : ℚ) / 1152921504606846976, (6352493751 : ℚ) / 576460752303423488⟩], ![⟨(-92102448089 : ℚ) / 576460752303423488, (184204897497 : ℚ) / 1152921504606846976⟩, ⟨(-126746466533 : ℚ) / 1152921504606846976, (126746466543 : ℚ) / 1152921504606846976⟩, ⟨(-114966307715 : ℚ) / 1152921504606846976, (28741576929 : ℚ) / 288230376151711744⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state68, box68⟩

end ABCFlow.Leg3Tangent.Q0

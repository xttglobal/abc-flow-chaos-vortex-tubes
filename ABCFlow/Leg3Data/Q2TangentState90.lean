/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State90
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box90 : Fin 2 → JetChecker.Box := ![![⟨(-167726282057 : ℚ) / 576460752303423488, (83863140419 : ℚ) / 288230376151711744⟩, ⟨(-62522527859 : ℚ) / 1152921504606846976, (62522527853 : ℚ) / 1152921504606846976⟩, ⟨(-18590629437 : ℚ) / 576460752303423488, (37181258877 : ℚ) / 1152921504606846976⟩], ![⟨(-785599599805 : ℚ) / 288230376151711744, (1571199199741 : ℚ) / 576460752303423488⟩, ⟨(-279050178267 : ℚ) / 576460752303423488, (34881272283 : ℚ) / 72057594037927936⟩, ⟨(-330899331547 : ℚ) / 1152921504606846976, (165449665775 : ℚ) / 576460752303423488⟩]]

def state90 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state90, box90⟩

end ABCFlow.Leg3Tangent.Q2

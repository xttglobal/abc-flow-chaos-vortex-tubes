/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State55
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-800366507 : ℚ) / 576460752303423488, (1600732703 : ℚ) / 1152921504606846976⟩, ⟨(-518894009 : ℚ) / 1152921504606846976, (518894007 : ℚ) / 1152921504606846976⟩, ⟨(-439032203 : ℚ) / 1152921504606846976, (109758051 : ℚ) / 288230376151711744⟩], ![⟨(-44547163017 : ℚ) / 576460752303423488, (89094327139 : ℚ) / 1152921504606846976⟩, ⟨(-6667556337 : ℚ) / 1152921504606846976, (6667556345 : ℚ) / 1152921504606846976⟩, ⟨(-4991826229 : ℚ) / 1152921504606846976, (4991826227 : ℚ) / 1152921504606846976⟩]]

def state55 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state55, box55⟩

end ABCFlow.Leg7Tangent.Q3

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-318208760131 : ℚ) / 576460752303423488, (79552190665 : ℚ) / 144115188075855872⟩, ⟨(-10264838911 : ℚ) / 144115188075855872, (20529677823 : ℚ) / 288230376151711744⟩, ⟨(-54151876567 : ℚ) / 1152921504606846976, (54151876569 : ℚ) / 1152921504606846976⟩], ![⟨(-2712444909309 : ℚ) / 576460752303423488, (5424889812227 : ℚ) / 1152921504606846976⟩, ⟨(-165530400853 : ℚ) / 288230376151711744, (41382600213 : ℚ) / 72057594037927936⟩, ⟨(-216438291837 : ℚ) / 576460752303423488, (108219145919 : ℚ) / 288230376151711744⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state95, box95⟩

end ABCFlow.Leg4Tangent.Q1

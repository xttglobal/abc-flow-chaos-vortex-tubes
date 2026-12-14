/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-97947204827 : ℚ) / 144115188075855872, (783577635851 : ℚ) / 1152921504606846976⟩, ⟨(-45286181221 : ℚ) / 576460752303423488, (90572362447 : ℚ) / 1152921504606846976⟩, ⟨(-67095597607 : ℚ) / 1152921504606846976, (16773899401 : ℚ) / 288230376151711744⟩], ![⟨(-5878025951727 : ℚ) / 1152921504606846976, (5878025950721 : ℚ) / 1152921504606846976⟩, ⟨(-320241399455 : ℚ) / 576460752303423488, (320241399459 : ℚ) / 576460752303423488⟩, ⟨(-233962228641 : ℚ) / 576460752303423488, (58490557159 : ℚ) / 144115188075855872⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state95, box95⟩

end ABCFlow.Leg8Tangent.Q2

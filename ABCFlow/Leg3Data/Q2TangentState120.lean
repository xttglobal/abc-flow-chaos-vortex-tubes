/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1805205552815 : ℚ) / 1152921504606846976, (902602775877 : ℚ) / 576460752303423488⟩, ⟨(-412263287819 : ℚ) / 576460752303423488, (412263287817 : ℚ) / 576460752303423488⟩, ⟨(-289042953345 : ℚ) / 1152921504606846976, (289042953349 : ℚ) / 1152921504606846976⟩], ![⟨(-1701500446619 : ℚ) / 144115188075855872, (3403000893271 : ℚ) / 288230376151711744⟩, ⟨(-3041205832123 : ℚ) / 576460752303423488, (380150729015 : ℚ) / 72057594037927936⟩, ⟨(-262193721575 : ℚ) / 144115188075855872, (2097549772599 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state120, box120⟩

end ABCFlow.Leg3Tangent.Q2

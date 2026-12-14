/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-1464121953 : ℚ) / 144115188075855872, (2928244639 : ℚ) / 288230376151711744⟩, ⟨(-2769752641 : ℚ) / 288230376151711744, (11079010573 : ℚ) / 1152921504606846976⟩, ⟨(-9691286927 : ℚ) / 1152921504606846976, (605705433 : ℚ) / 72057594037927936⟩], ![⟨(-237395469433 : ℚ) / 1152921504606846976, (237395465685 : ℚ) / 1152921504606846976⟩, ⟨(-47594956973 : ℚ) / 576460752303423488, (47594956969 : ℚ) / 576460752303423488⟩, ⟨(-82910075599 : ℚ) / 1152921504606846976, (41455037799 : ℚ) / 576460752303423488⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state66, box66⟩

end ABCFlow.Leg4Tangent.Q1

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State38
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box38 : Fin 2 → JetChecker.Box := ![![⟨(-25028605 : ℚ) / 1152921504606846976, (12514305 : ℚ) / 576460752303423488⟩, ⟨(-8021653 : ℚ) / 1152921504606846976, (4010823 : ℚ) / 576460752303423488⟩, ⟨(-1872069 : ℚ) / 576460752303423488, (3744137 : ℚ) / 1152921504606846976⟩], ![⟨(-2270901027 : ℚ) / 576460752303423488, (4541802065 : ℚ) / 1152921504606846976⟩, ⟨(-534900081 : ℚ) / 576460752303423488, (267450039 : ℚ) / 288230376151711744⟩, ⟨(-37745999 : ℚ) / 144115188075855872, (301967991 : ℚ) / 1152921504606846976⟩]]

def state38 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state38, box38⟩

end ABCFlow.Leg4Tangent.Q2

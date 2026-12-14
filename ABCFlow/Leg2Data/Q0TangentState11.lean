/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State11
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box11 : Fin 2 → JetChecker.Box := ![![⟨(-151387 : ℚ) / 1152921504606846976, (151391 : ℚ) / 1152921504606846976⟩, ⟨(-119697 : ℚ) / 1152921504606846976, (119695 : ℚ) / 1152921504606846976⟩, ⟨(-86295 : ℚ) / 1152921504606846976, (86293 : ℚ) / 1152921504606846976⟩], ![⟨(-19054935 : ℚ) / 576460752303423488, (2381867 : ℚ) / 72057594037927936⟩, ⟨(-30253147 : ℚ) / 1152921504606846976, (7563287 : ℚ) / 288230376151711744⟩, ⟨(-21877939 : ℚ) / 1152921504606846976, (5469485 : ℚ) / 288230376151711744⟩]]

def state11 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state11, box11⟩

end ABCFlow.Leg2Tangent.Q0

/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-1329589449 : ℚ) / 144115188075855872, (10636713709 : ℚ) / 1152921504606846976⟩, ⟨(-8817371969 : ℚ) / 1152921504606846976, (8817371961 : ℚ) / 1152921504606846976⟩, ⟨(-8380855181 : ℚ) / 1152921504606846976, (523803449 : ℚ) / 72057594037927936⟩], ![⟨(-238222612335 : ℚ) / 1152921504606846976, (238222611471 : ℚ) / 1152921504606846976⟩, ⟨(-77240943687 : ℚ) / 1152921504606846976, (19310235921 : ℚ) / 288230376151711744⟩, ⟨(-73019227261 : ℚ) / 1152921504606846976, (9127403407 : ℚ) / 144115188075855872⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state65, box65⟩

end ABCFlow.Leg4Tangent.Q0

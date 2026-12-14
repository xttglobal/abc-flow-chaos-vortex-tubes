/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State7
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box7 : Fin 2 → JetChecker.Box := ![![⟨(-57761 : ℚ) / 1152921504606846976, (57763 : ℚ) / 1152921504606846976⟩, ⟨(-55055 : ℚ) / 1152921504606846976, (3441 : ℚ) / 72057594037927936⟩, ⟨(-47909 : ℚ) / 1152921504606846976, (11977 : ℚ) / 288230376151711744⟩], ![⟨(-3243767 : ℚ) / 288230376151711744, (12975071 : ℚ) / 1152921504606846976⟩, ⟨(-12426103 : ℚ) / 1152921504606846976, (12426105 : ℚ) / 1152921504606846976⟩, ⟨(-2706961 : ℚ) / 288230376151711744, (10827845 : ℚ) / 1152921504606846976⟩]]

def state7 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state7, box7⟩

end ABCFlow.Leg7Tangent.Q3

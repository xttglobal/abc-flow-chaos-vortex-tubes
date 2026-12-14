/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-68710323673 : ℚ) / 144115188075855872, (137420646739 : ℚ) / 288230376151711744⟩, ⟨(-667709703105 : ℚ) / 1152921504606846976, (667709703103 : ℚ) / 1152921504606846976⟩, ⟨(-587511416601 : ℚ) / 1152921504606846976, (146877854145 : ℚ) / 288230376151711744⟩], ![⟨(-3865470043967 : ℚ) / 1152921504606846976, (3865470044225 : ℚ) / 1152921504606846976⟩, ⟨(-4271291716131 : ℚ) / 1152921504606846976, (4271291716129 : ℚ) / 1152921504606846976⟩, ⟨(-3634334025091 : ℚ) / 1152921504606846976, (908583506277 : ℚ) / 288230376151711744⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state113, box113⟩

end ABCFlow.Leg7Tangent.Q1

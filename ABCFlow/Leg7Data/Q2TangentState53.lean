/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State53
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box53 : Fin 2 → JetChecker.Box := ![![⟨(-960702201 : ℚ) / 1152921504606846976, (480351697 : ℚ) / 576460752303423488⟩, ⟨(-129440627 : ℚ) / 576460752303423488, (32360159 : ℚ) / 144115188075855872⟩, ⟨(-226657537 : ℚ) / 1152921504606846976, (226657535 : ℚ) / 1152921504606846976⟩], ![⟨(-63461679761 : ℚ) / 1152921504606846976, (63461680997 : ℚ) / 1152921504606846976⟩, ⟨(-1031818519 : ℚ) / 288230376151711744, (2063637045 : ℚ) / 576460752303423488⟩, ⟨(-1468098237 : ℚ) / 576460752303423488, (1468098237 : ℚ) / 576460752303423488⟩]]

def state53 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state53, box53⟩

end ABCFlow.Leg7Tangent.Q2

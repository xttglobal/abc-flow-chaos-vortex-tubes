/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-732939739587 : ℚ) / 144115188075855872, (5863517919115 : ℚ) / 1152921504606846976⟩, ⟨(-1245401369287 : ℚ) / 1152921504606846976, (622700684641 : ℚ) / 576460752303423488⟩, ⟨(-436918324943 : ℚ) / 1152921504606846976, (436918324941 : ℚ) / 1152921504606846976⟩], ![⟨(-4686016585421 : ℚ) / 144115188075855872, (18744066342847 : ℚ) / 576460752303423488⟩, ⟨(-244205963179 : ℚ) / 36028797018963968, (7814590821781 : ℚ) / 1152921504606846976⟩, ⟨(-1350169876863 : ℚ) / 576460752303423488, (675084938441 : ℚ) / 288230376151711744⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state125, box125⟩

end ABCFlow.Leg7Tangent.Q2

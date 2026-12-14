/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State101
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box101 : Fin 2 → JetChecker.Box := ![![⟨(-495160454767 : ℚ) / 576460752303423488, (247580227113 : ℚ) / 288230376151711744⟩, ⟨(-174076998729 : ℚ) / 1152921504606846976, (87038499367 : ℚ) / 576460752303423488⟩, ⟨(-51468011177 : ℚ) / 576460752303423488, (51468011177 : ℚ) / 576460752303423488⟩], ![⟨(-7734710518299 : ℚ) / 1152921504606846976, (3867355261089 : ℚ) / 576460752303423488⟩, ⟨(-603334130685 : ℚ) / 576460752303423488, (301667065339 : ℚ) / 288230376151711744⟩, ⟨(-678755198597 : ℚ) / 1152921504606846976, (678755198609 : ℚ) / 1152921504606846976⟩]]

def state101 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state101, box101⟩

end ABCFlow.Leg7Tangent.Q3

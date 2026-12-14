/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-504253119161 : ℚ) / 1152921504606846976, (126063280215 : ℚ) / 288230376151711744⟩, ⟨(-563170573643 : ℚ) / 1152921504606846976, (70396321705 : ℚ) / 144115188075855872⟩, ⟨(-130707938755 : ℚ) / 288230376151711744, (522831755017 : ℚ) / 1152921504606846976⟩], ![⟨(-1810911849019 : ℚ) / 576460752303423488, (28295497655 : ℚ) / 9007199254740992⟩, ⟨(-1817338872303 : ℚ) / 576460752303423488, (454334718073 : ℚ) / 144115188075855872⟩, ⟨(-1620618668173 : ℚ) / 576460752303423488, (1620618668197 : ℚ) / 576460752303423488⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state112, box112⟩

end ABCFlow.Leg7Tangent.Q2

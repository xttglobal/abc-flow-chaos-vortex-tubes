/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-57774151925 : ℚ) / 144115188075855872, (231096605737 : ℚ) / 576460752303423488⟩, ⟨(-40570095281 : ℚ) / 576460752303423488, (40570095283 : ℚ) / 576460752303423488⟩, ⟨(-48976327735 : ℚ) / 1152921504606846976, (12244081933 : ℚ) / 288230376151711744⟩], ![⟨(-3957994070735 : ℚ) / 1152921504606846976, (3957994073253 : ℚ) / 1152921504606846976⟩, ⟨(-661519250391 : ℚ) / 1152921504606846976, (330759625199 : ℚ) / 576460752303423488⟩, ⟨(-99490087389 : ℚ) / 288230376151711744, (198980174775 : ℚ) / 576460752303423488⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state92, box92⟩

end ABCFlow.Leg4Tangent.Q3

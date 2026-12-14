/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State83
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box83 : Fin 2 → JetChecker.Box := ![![⟨(-89124590723 : ℚ) / 576460752303423488, (44562295275 : ℚ) / 288230376151711744⟩, ⟨(-18064984221 : ℚ) / 288230376151711744, (72259936885 : ℚ) / 1152921504606846976⟩, ⟨(-75175281917 : ℚ) / 1152921504606846976, (75175281911 : ℚ) / 1152921504606846976⟩], ![⟨(-84425409335 : ℚ) / 72057594037927936, (675403275625 : ℚ) / 576460752303423488⟩, ⟨(-130471789761 : ℚ) / 288230376151711744, (521887159047 : ℚ) / 1152921504606846976⟩, ⟨(-33892071411 : ℚ) / 72057594037927936, (542273142577 : ℚ) / 1152921504606846976⟩]]

def state83 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state83, box83⟩

end ABCFlow.Leg8Tangent.Q0

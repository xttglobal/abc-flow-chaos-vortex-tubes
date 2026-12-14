/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-910642651 : ℚ) / 1152921504606846976, (910641847 : ℚ) / 1152921504606846976⟩, ⟨(-65670485 : ℚ) / 288230376151711744, (32835241 : ℚ) / 144115188075855872⟩, ⟨(-230313677 : ℚ) / 1152921504606846976, (115156839 : ℚ) / 576460752303423488⟩], ![⟨(-69641638045 : ℚ) / 1152921504606846976, (34820818837 : ℚ) / 576460752303423488⟩, ⟨(-4013126239 : ℚ) / 1152921504606846976, (2006563119 : ℚ) / 576460752303423488⟩, ⟨(-3012764305 : ℚ) / 1152921504606846976, (3012764303 : ℚ) / 1152921504606846976⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state54, box54⟩

end ABCFlow.Leg4Tangent.Q0

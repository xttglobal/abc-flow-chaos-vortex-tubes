/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State15
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box15 : Fin 2 → JetChecker.Box := ![![⟨(-405111 : ℚ) / 1152921504606846976, (50639 : ℚ) / 144115188075855872⟩, ⟨(-75473 : ℚ) / 144115188075855872, (301891 : ℚ) / 576460752303423488⟩, ⟨(-84773 : ℚ) / 576460752303423488, (84773 : ℚ) / 576460752303423488⟩], ![⟨(-4160315 : ℚ) / 1152921504606846976, (4160319 : ℚ) / 1152921504606846976⟩, ⟨(-6138551 : ℚ) / 1152921504606846976, (6138549 : ℚ) / 1152921504606846976⟩, ⟨(-230641 : ℚ) / 144115188075855872, (230641 : ℚ) / 144115188075855872⟩]]

def state15 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state15, box15⟩

end ABCFlow.Leg6Tangent.Q2

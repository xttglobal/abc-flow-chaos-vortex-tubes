/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-27994077 : ℚ) / 1152921504606846976, (6998527 : ℚ) / 288230376151711744⟩, ⟨(-16819261 : ℚ) / 1152921504606846976, (8409639 : ℚ) / 576460752303423488⟩, ⟨(-14195863 : ℚ) / 1152921504606846976, (7097931 : ℚ) / 576460752303423488⟩], ![⟨(-269356423 : ℚ) / 576460752303423488, (538712851 : ℚ) / 1152921504606846976⟩, ⟨(-366015847 : ℚ) / 1152921504606846976, (45751981 : ℚ) / 144115188075855872⟩, ⟨(-339774617 : ℚ) / 1152921504606846976, (84943655 : ℚ) / 288230376151711744⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state29, box29⟩

end ABCFlow.Leg6Tangent.Q3

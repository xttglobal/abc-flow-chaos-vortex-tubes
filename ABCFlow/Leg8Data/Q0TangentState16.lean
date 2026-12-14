/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State16
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box16 : Fin 2 → JetChecker.Box := ![![⟨(-433999 : ℚ) / 1152921504606846976, (108499 : ℚ) / 288230376151711744⟩, ⟨(-312199 : ℚ) / 1152921504606846976, (312195 : ℚ) / 1152921504606846976⟩, ⟨(-112529 : ℚ) / 1152921504606846976, (112525 : ℚ) / 1152921504606846976⟩], ![⟨(-5975917 : ℚ) / 72057594037927936, (95614679 : ℚ) / 1152921504606846976⟩, ⟨(-68875875 : ℚ) / 1152921504606846976, (68875879 : ℚ) / 1152921504606846976⟩, ⟨(-6187815 : ℚ) / 288230376151711744, (24751263 : ℚ) / 1152921504606846976⟩]]

def state16 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state16, box16⟩

end ABCFlow.Leg8Tangent.Q0

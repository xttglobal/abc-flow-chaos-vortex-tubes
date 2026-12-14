/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State58
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box58 : Fin 2 → JetChecker.Box := ![![⟨(-453907721 : ℚ) / 144115188075855872, (1815630609 : ℚ) / 576460752303423488⟩, ⟨(-1710997059 : ℚ) / 1152921504606846976, (1710997057 : ℚ) / 1152921504606846976⟩, ⟨(-1480864853 : ℚ) / 1152921504606846976, (370216213 : ℚ) / 288230376151711744⟩], ![⟨(-132056844315 : ℚ) / 1152921504606846976, (66028423727 : ℚ) / 576460752303423488⟩, ⟨(-1009228855 : ℚ) / 72057594037927936, (16147661687 : ℚ) / 1152921504606846976⟩, ⟨(-6771960639 : ℚ) / 576460752303423488, (13543921279 : ℚ) / 1152921504606846976⟩]]

def state58 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state58, box58⟩

end ABCFlow.Leg8Tangent.Q0

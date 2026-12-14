/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State35
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-14353899 : ℚ) / 1152921504606846976, (14353947 : ℚ) / 1152921504606846976⟩, ⟨(-384879 : ℚ) / 72057594037927936, (6158079 : ℚ) / 1152921504606846976⟩, ⟨(-281339 : ℚ) / 144115188075855872, (2250711 : ℚ) / 1152921504606846976⟩], ![⟨(-1295171071 : ℚ) / 576460752303423488, (647585535 : ℚ) / 288230376151711744⟩, ⟨(-930001807 : ℚ) / 1152921504606846976, (232500451 : ℚ) / 288230376151711744⟩, ⟨(-220319853 : ℚ) / 1152921504606846976, (220319855 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state35, box35⟩

end ABCFlow.Leg2Tangent.Q2

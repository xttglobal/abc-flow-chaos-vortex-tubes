/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2488982363867 : ℚ) / 576460752303423488, (4977964727075 : ℚ) / 1152921504606846976⟩, ⟨(-645204631825 : ℚ) / 1152921504606846976, (645204631827 : ℚ) / 1152921504606846976⟩, ⟨(-87575617589 : ℚ) / 576460752303423488, (175151235187 : ℚ) / 1152921504606846976⟩], ![⟨(-34920883639177 : ℚ) / 1152921504606846976, (8730220909895 : ℚ) / 288230376151711744⟩, ⟨(-4435663693909 : ℚ) / 1152921504606846976, (4435663693927 : ℚ) / 1152921504606846976⟩, ⟨(-1184526889791 : ℚ) / 1152921504606846976, (1184526889803 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state127, box127⟩

end ABCFlow.Leg2Tangent.Q0

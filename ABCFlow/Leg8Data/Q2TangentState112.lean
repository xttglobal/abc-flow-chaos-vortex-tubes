/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-222676731171 : ℚ) / 576460752303423488, (222676730795 : ℚ) / 576460752303423488⟩, ⟨(-277429503707 : ℚ) / 576460752303423488, (277429503711 : ℚ) / 576460752303423488⟩, ⟨(-461041544793 : ℚ) / 1152921504606846976, (230520772391 : ℚ) / 576460752303423488⟩], ![⟨(-2974041042151 : ℚ) / 1152921504606846976, (1487020520937 : ℚ) / 576460752303423488⟩, ⟨(-3363416605495 : ℚ) / 1152921504606846976, (3363416605505 : ℚ) / 1152921504606846976⟩, ⟨(-676706578843 : ℚ) / 288230376151711744, (2706826315361 : ℚ) / 1152921504606846976⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state112, box112⟩

end ABCFlow.Leg8Tangent.Q2

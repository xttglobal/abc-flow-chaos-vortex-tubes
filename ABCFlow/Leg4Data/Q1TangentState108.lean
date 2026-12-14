/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-215302934335 : ℚ) / 576460752303423488, (6728216743 : ℚ) / 18014398509481984⟩, ⟨(-279225080703 : ℚ) / 1152921504606846976, (139612540355 : ℚ) / 576460752303423488⟩, ⟨(-161803679345 : ℚ) / 1152921504606846976, (161803679349 : ℚ) / 1152921504606846976⟩], ![⟨(-219742437545 : ℚ) / 72057594037927936, (3515878997083 : ℚ) / 1152921504606846976⟩, ⟨(-487964132975 : ℚ) / 288230376151711744, (487964132973 : ℚ) / 288230376151711744⟩, ⟨(-533692092431 : ℚ) / 576460752303423488, (1067384184863 : ℚ) / 1152921504606846976⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state108, box108⟩

end ABCFlow.Leg4Tangent.Q1

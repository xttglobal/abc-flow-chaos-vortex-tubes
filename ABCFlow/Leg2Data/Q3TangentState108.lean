/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-156443781797 : ℚ) / 576460752303423488, (78221890901 : ℚ) / 288230376151711744⟩, ⟨(-62337660959 : ℚ) / 288230376151711744, (31168830479 : ℚ) / 144115188075855872⟩, ⟨(-96323423079 : ℚ) / 576460752303423488, (96323423083 : ℚ) / 576460752303423488⟩], ![⟨(-323433763655 : ℚ) / 144115188075855872, (646867527041 : ℚ) / 288230376151711744⟩, ⟨(-1801117428257 : ℚ) / 1152921504606846976, (1801117428273 : ℚ) / 1152921504606846976⟩, ⟨(-658598982123 : ℚ) / 576460752303423488, (658598982115 : ℚ) / 576460752303423488⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state108, box108⟩

end ABCFlow.Leg2Tangent.Q3

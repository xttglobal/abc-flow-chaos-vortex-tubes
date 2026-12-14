/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State126
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box126 : Fin 2 → JetChecker.Box := ![![⟨(-3075427720615 : ℚ) / 576460752303423488, (6150855441849 : ℚ) / 1152921504606846976⟩, ⟨(-911103409339 : ℚ) / 1152921504606846976, (113887926163 : ℚ) / 144115188075855872⟩, ⟨(-131471650715 : ℚ) / 576460752303423488, (262943301413 : ℚ) / 1152921504606846976⟩], ![⟨(-18663508107943 : ℚ) / 576460752303423488, (18663508108223 : ℚ) / 576460752303423488⟩, ⟨(-5423595949845 : ℚ) / 1152921504606846976, (1355898987469 : ℚ) / 288230376151711744⟩, ⟨(-192593437087 : ℚ) / 144115188075855872, (385186874177 : ℚ) / 288230376151711744⟩]]

def state126 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state126, box126⟩

end ABCFlow.Leg8Tangent.Q3

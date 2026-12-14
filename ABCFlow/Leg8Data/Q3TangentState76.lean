/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-54607821079 : ℚ) / 1152921504606846976, (3412988827 : ℚ) / 72057594037927936⟩, ⟨(-10751854159 : ℚ) / 288230376151711744, (21503708323 : ℚ) / 576460752303423488⟩, ⟨(-23929799689 : ℚ) / 576460752303423488, (47859599373 : ℚ) / 1152921504606846976⟩], ![⟨(-218663677625 : ℚ) / 576460752303423488, (437327355489 : ℚ) / 1152921504606846976⟩, ⟨(-78366082001 : ℚ) / 288230376151711744, (156732164005 : ℚ) / 576460752303423488⟩, ⟨(-173531565811 : ℚ) / 576460752303423488, (173531565815 : ℚ) / 576460752303423488⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state76, box76⟩

end ABCFlow.Leg8Tangent.Q3

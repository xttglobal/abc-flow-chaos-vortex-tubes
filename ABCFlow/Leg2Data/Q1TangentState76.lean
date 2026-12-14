/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State76
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box76 : Fin 2 → JetChecker.Box := ![![⟨(-42472071931 : ℚ) / 1152921504606846976, (21236035769 : ℚ) / 576460752303423488⟩, ⟨(-32696195055 : ℚ) / 1152921504606846976, (32696195045 : ℚ) / 1152921504606846976⟩, ⟨(-4626226305 : ℚ) / 144115188075855872, (9252452611 : ℚ) / 288230376151711744⟩], ![⟨(-396103532453 : ℚ) / 1152921504606846976, (198051766087 : ℚ) / 576460752303423488⟩, ⟨(-17236333203 : ℚ) / 72057594037927936, (34472666405 : ℚ) / 144115188075855872⟩, ⟨(-310533987203 : ℚ) / 1152921504606846976, (38816748401 : ℚ) / 144115188075855872⟩]]

def state76 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state76, box76⟩

end ABCFlow.Leg2Tangent.Q1

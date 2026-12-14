/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-649996540711 : ℚ) / 1152921504606846976, (81249568043 : ℚ) / 144115188075855872⟩, ⟨(-39566130657 : ℚ) / 576460752303423488, (9891532663 : ℚ) / 144115188075855872⟩, ⟨(-14313572163 : ℚ) / 288230376151711744, (57254288657 : ℚ) / 1152921504606846976⟩], ![⟨(-2825907693183 : ℚ) / 576460752303423488, (5651815386167 : ℚ) / 1152921504606846976⟩, ⟨(-39411798827 : ℚ) / 72057594037927936, (315294390619 : ℚ) / 576460752303423488⟩, ⟨(-445221700975 : ℚ) / 1152921504606846976, (445221700973 : ℚ) / 1152921504606846976⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state97, box97⟩

end ABCFlow.Leg2Tangent.Q2

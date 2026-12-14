/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-905127 : ℚ) / 1152921504606846976, (905125 : ℚ) / 1152921504606846976⟩, ⟨(-91707 : ℚ) / 144115188075855872, (45853 : ℚ) / 72057594037927936⟩, ⟨(-36097 : ℚ) / 288230376151711744, (36097 : ℚ) / 288230376151711744⟩], ![⟨(-110969255 : ℚ) / 576460752303423488, (221938505 : ℚ) / 1152921504606846976⟩, ⟨(-180081369 : ℚ) / 1152921504606846976, (180081367 : ℚ) / 1152921504606846976⟩, ⟨(-16546975 : ℚ) / 576460752303423488, (517093 : ℚ) / 18014398509481984⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state22, box22⟩

end ABCFlow.Leg2Tangent.Q1

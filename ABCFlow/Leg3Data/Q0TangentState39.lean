/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State39
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box39 : Fin 2 → JetChecker.Box := ![![⟨(-4163465 : ℚ) / 144115188075855872, (16653847 : ℚ) / 576460752303423488⟩, ⟨(-1226837 : ℚ) / 144115188075855872, (9814683 : ℚ) / 1152921504606846976⟩, ⟨(-1241775 : ℚ) / 288230376151711744, (4967101 : ℚ) / 1152921504606846976⟩], ![⟨(-5447571853 : ℚ) / 1152921504606846976, (680946493 : ℚ) / 144115188075855872⟩, ⟨(-557167843 : ℚ) / 576460752303423488, (1114335703 : ℚ) / 1152921504606846976⟩, ⟨(-336093567 : ℚ) / 1152921504606846976, (336093567 : ℚ) / 1152921504606846976⟩]]

def state39 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state39, box39⟩

end ABCFlow.Leg3Tangent.Q0

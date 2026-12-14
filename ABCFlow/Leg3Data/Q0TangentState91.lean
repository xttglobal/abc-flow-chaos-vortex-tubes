/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State91
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box91 : Fin 2 → JetChecker.Box := ![![⟨(-375317387653 : ℚ) / 1152921504606846976, (187658693485 : ℚ) / 576460752303423488⟩, ⟨(-31432320013 : ℚ) / 576460752303423488, (7858080001 : ℚ) / 144115188075855872⟩, ⟨(-36824367913 : ℚ) / 1152921504606846976, (36824367925 : ℚ) / 1152921504606846976⟩], ![⟨(-1753023724863 : ℚ) / 576460752303423488, (3506047452193 : ℚ) / 1152921504606846976⟩, ⟨(-558862215211 : ℚ) / 1152921504606846976, (279431107607 : ℚ) / 576460752303423488⟩, ⟨(-81486991457 : ℚ) / 288230376151711744, (81486991457 : ℚ) / 288230376151711744⟩]]

def state91 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state91, box91⟩

end ABCFlow.Leg3Tangent.Q0

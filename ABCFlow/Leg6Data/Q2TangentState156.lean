/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State156
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box156 : Fin 2 → JetChecker.Box := ![![⟨(-64501615387 : ℚ) / 18014398509481984, (4128103397607 : ℚ) / 1152921504606846976⟩, ⟨(-319216212127 : ℚ) / 1152921504606846976, (319216212181 : ℚ) / 1152921504606846976⟩, ⟨(-105834900225 : ℚ) / 576460752303423488, (211669800445 : ℚ) / 1152921504606846976⟩], ![⟨(-42313084799977 : ℚ) / 1152921504606846976, (661141950121 : ℚ) / 18014398509481984⟩, ⟨(-978780899789 : ℚ) / 576460752303423488, (1957561799613 : ℚ) / 1152921504606846976⟩, ⟨(-1218069485615 : ℚ) / 1152921504606846976, (609034742809 : ℚ) / 576460752303423488⟩]]

def state156 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state156, box156⟩

end ABCFlow.Leg6Tangent.Q2

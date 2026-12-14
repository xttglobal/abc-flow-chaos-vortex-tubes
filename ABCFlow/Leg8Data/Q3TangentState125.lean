/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State125
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box125 : Fin 2 → JetChecker.Box := ![![⟨(-5424868483337 : ℚ) / 1152921504606846976, (2712434241943 : ℚ) / 576460752303423488⟩, ⟨(-240774772625 : ℚ) / 288230376151711744, (30096846577 : ℚ) / 36028797018963968⟩, ⟨(-293005845989 : ℚ) / 1152921504606846976, (146502922985 : ℚ) / 576460752303423488⟩], ![⟨(-32927689705845 : ℚ) / 1152921504606846976, (4115961213293 : ℚ) / 144115188075855872⟩, ⟨(-5735465622699 : ℚ) / 1152921504606846976, (1433866405683 : ℚ) / 288230376151711744⟩, ⟨(-1717903576831 : ℚ) / 1152921504606846976, (429475894211 : ℚ) / 288230376151711744⟩]]

def state125 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state125, box125⟩

end ABCFlow.Leg8Tangent.Q3

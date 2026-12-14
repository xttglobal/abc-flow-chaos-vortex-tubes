/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-394598305355 : ℚ) / 1152921504606846976, (394598305651 : ℚ) / 1152921504606846976⟩, ⟨(-44202280687 : ℚ) / 144115188075855872, (353618245513 : ℚ) / 1152921504606846976⟩, ⟨(-151464489011 : ℚ) / 576460752303423488, (302928978001 : ℚ) / 1152921504606846976⟩], ![⟨(-43361485577 : ℚ) / 18014398509481984, (346891884677 : ℚ) / 144115188075855872⟩, ⟨(-2190559800361 : ℚ) / 1152921504606846976, (1095279900177 : ℚ) / 576460752303423488⟩, ⟨(-1783472958717 : ℚ) / 1152921504606846976, (891736479365 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state109, box109⟩

end ABCFlow.Leg8Tangent.Q3

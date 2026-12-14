/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1813310647797 : ℚ) / 1152921504606846976, (1813310648303 : ℚ) / 1152921504606846976⟩, ⟨(-829458716163 : ℚ) / 1152921504606846976, (829458716121 : ℚ) / 1152921504606846976⟩, ⟨(-291090327431 : ℚ) / 1152921504606846976, (291090327403 : ℚ) / 1152921504606846976⟩], ![⟨(-13694652675155 : ℚ) / 1152921504606846976, (13694652674169 : ℚ) / 1152921504606846976⟩, ⟨(-6128813149295 : ℚ) / 1152921504606846976, (383050821827 : ℚ) / 72057594037927936⟩, ⟨(-2115976532241 : ℚ) / 1152921504606846976, (1057988266097 : ℚ) / 576460752303423488⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state120, box120⟩

end ABCFlow.Leg3Tangent.Q3

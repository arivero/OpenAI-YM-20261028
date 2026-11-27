r"""Glyph tables for the TeX fonts embedded in the two manuscripts.

Every table maps a character code (the byte in the PDF content stream, which
for these simple Type 1C fonts selects a glyph through the font's built-in
encoding) to ``(glyph_name, unicode, kind)``.

* ``glyph_name`` is the PostScript glyph name used at that slot by the AMS /
  BlueSky Type 1 versions of the Computer Modern and AMS fonts.  The extractor
  compares it with the glyph name actually found in each embedded font program
  and reports every disagreement, so a wrong row in a table cannot pass
  silently for any code that occurs in the documents.
* ``unicode`` is the replacement text.
* ``kind`` marks glyphs that need layout treatment (see KIND_* below).

Sources for the encodings (standard TeX font encodings, as documented in
"LaTeX font encodings" by Frank Mittelbach, Robin Fairbairns and Werner
Lemberg, encguide.pdf, and in the font tables of The TeXbook, Appendix F):

* OML  - TeX math italic (cmmi*, cmmib*):      encguide.pdf section "OML".
* OMS  - TeX math symbols (cmsy*, cmbsy*):      encguide.pdf section "OMS".
* OMX  - TeX math extension (cmex*):            encguide.pdf section "OMX".
* OT1  - TeX text (cmr*, cmbx*, cmss*):         encguide.pdf section "OT1".
* U    - AMS symbol fonts msam* and msbm*: the slot assignments of
         amssymb.sty / amsfonts (\DeclareMathSymbol{...}{...}{AMSa|AMSb}{"xx}),
         see also the AMSFonts user's guide (amsfndoc), tables of msam10/msbm10.
* U    - Euler Fraktur (eufm*): letters at their ASCII slots.
* U    - Ralph Smith's Formal Script (rsfs*): capitals at their ASCII slots.

Unicode choices follow the unicode-math / STIX mapping (unimath-symbols.pdf)
where one exists; deviations are commented.
"""

# --------------------------------------------------------------------------
# kinds
KIND_ACCENT = "accent"        # math accent; unicode is a combining character
KIND_WIDE_ACCENT = "waccent"  # wide accent from cmex/msbm; combining character
KIND_BIGOP = "bigop"          # large operator (sum, integral, ...)
KIND_DELIM = "delim"          # single sized delimiter glyph
KIND_PIECE = "piece"          # piece of an extensible delimiter
KIND_NEG = "neg"              # \not slash, overlays the following relation
KIND_MAPSTO = "mapstochar"    # bar of \mapsto, combines with a following arrow
KIND_LHOOK = "lhook"          # left hook of \hookrightarrow
KIND_RHOOK = "rhook"          # right hook of \hookleftarrow
KIND_RADICAL = "radical"      # radical sign
KIND_PRIME = "prime"          # prime (lives at superscript position in TeX)

# --------------------------------------------------------------------------
# helpers for mathematical alphanumerics (Unicode block 1D400-1D7FF) with the
# Letterlike-Symbols exceptions required by Unicode.

_SCRIPT_EXC = {"B": "ℬ", "E": "ℰ", "F": "ℱ", "H": "ℋ",
               "I": "ℐ", "L": "ℒ", "M": "ℳ", "R": "ℛ",
               "e": "ℯ", "g": "ℊ", "o": "ℴ"}
_FRAK_EXC = {"C": "ℭ", "H": "ℌ", "I": "ℑ", "R": "ℜ",
             "Z": "ℨ"}
_BB_EXC = {"C": "ℂ", "H": "ℍ", "N": "ℕ", "P": "ℙ",
           "Q": "ℚ", "R": "ℝ", "Z": "ℤ"}


def _alpha(letter, cap_base, small_base, exc=None):
    if exc and letter in exc:
        return exc[letter]
    if "A" <= letter <= "Z":
        return chr(cap_base + ord(letter) - ord("A"))
    if "a" <= letter <= "z":
        if small_base is None:
            return letter
        return chr(small_base + ord(letter) - ord("a"))
    return letter


def script(letter):        # MATHEMATICAL SCRIPT
    return _alpha(letter, 0x1D49C, 0x1D4B6, _SCRIPT_EXC)


def fraktur(letter):       # MATHEMATICAL FRAKTUR
    return _alpha(letter, 0x1D504, 0x1D51E, _FRAK_EXC)


def doublestruck(letter):  # MATHEMATICAL DOUBLE-STRUCK
    return _alpha(letter, 0x1D538, None, _BB_EXC)


def bold(letter):          # MATHEMATICAL BOLD
    if letter.isdigit():
        return chr(0x1D7CE + int(letter))
    return _alpha(letter, 0x1D400, 0x1D41A)


def bolditalic(letter):    # MATHEMATICAL BOLD ITALIC
    return _alpha(letter, 0x1D468, 0x1D482)


def sansserif(letter):     # MATHEMATICAL SANS-SERIF
    return _alpha(letter, 0x1D5A0, 0x1D5BA)


_UC = [chr(c) for c in range(ord("A"), ord("Z") + 1)]
_LC = [chr(c) for c in range(ord("a"), ord("z") + 1)]
_DIGIT_NAMES = ["zero", "one", "two", "three", "four", "five", "six",
                "seven", "eight", "nine"]

# --------------------------------------------------------------------------
# OML: cmmi (math italic).  Latin letters are mapped to plain ASCII letters
# (not to MATHEMATICAL ITALIC) so that the text stays searchable; Greek
# letters to the Greek block.  Upper-case Greek in OML is \varGamma etc.

OML = {
    0x00: ("Gamma", "Γ", None), 0x01: ("Delta", "Δ", None),
    0x02: ("Theta", "Θ", None), 0x03: ("Lambda", "Λ", None),
    0x04: ("Xi", "Ξ", None), 0x05: ("Pi", "Π", None),
    0x06: ("Sigma", "Σ", None), 0x07: ("Upsilon", "Υ", None),
    0x08: ("Phi", "Φ", None), 0x09: ("Psi", "Ψ", None),
    0x0A: ("Omega", "Ω", None),
    0x0B: ("alpha", "α", None), 0x0C: ("beta", "β", None),
    0x0D: ("gamma", "γ", None), 0x0E: ("delta", "δ", None),
    0x0F: ("epsilon1", "ϵ", None),  # \epsilon: lunate epsilon
    0x10: ("zeta", "ζ", None), 0x11: ("eta", "η", None),
    0x12: ("theta", "θ", None), 0x13: ("iota", "ι", None),
    0x14: ("kappa", "κ", None), 0x15: ("lambda", "λ", None),
    0x16: ("mu", "μ", None),        # Greek mu, not U+00B5 micro sign
    0x17: ("nu", "ν", None), 0x18: ("xi", "ξ", None),
    0x19: ("pi", "π", None), 0x1A: ("rho", "ρ", None),
    0x1B: ("sigma", "σ", None), 0x1C: ("tau", "τ", None),
    0x1D: ("upsilon", "υ", None),
    0x1E: ("phi", "ϕ", None),       # \phi: straight phi
    0x1F: ("chi", "χ", None), 0x20: ("psi", "ψ", None),
    0x21: ("omega", "ω", None),
    0x22: ("epsilon", "ε", None),   # \varepsilon
    0x23: ("theta1", "ϑ", None),    # \vartheta
    0x24: ("pi1", "ϖ", None),       # \varpi
    0x25: ("rho1", "ϱ", None),      # \varrho
    0x26: ("sigma1", "ς", None),    # \varsigma
    0x27: ("phi1", "φ", None),      # \varphi
    0x28: ("harpoonleftup", "↼", None),
    0x29: ("harpoonleftdown", "↽", None),
    0x2A: ("harpoonrightup", "⇀", None),
    0x2B: ("harpoonrightdown", "⇁", None),
    0x2C: ("arrowhookleft", "↪", KIND_LHOOK),   # \lhook (of \hookrightarrow)
    0x2D: ("arrowhookright", "↩", KIND_RHOOK),  # \rhook (of \hookleftarrow)
    0x2E: ("triangleright", "▹", None),
    0x2F: ("triangleleft", "◃", None),
    0x3A: ("period", ".", None), 0x3B: ("comma", ",", None),
    0x3C: ("less", "<", None), 0x3D: ("slash", "/", None),
    0x3E: ("greater", ">", None),
    0x3F: ("star", "⋆", None),
    0x40: ("partialdiff", "∂", None),
    0x5B: ("flat", "♭", None), 0x5C: ("natural", "♮", None),
    0x5D: ("sharp", "♯", None),
    0x5E: ("slurbelow", "⌣", None), 0x5F: ("slurabove", "⌢", None),
    0x60: ("lscript", "ℓ", None),
    0x7B: ("dotlessi", "ı", None), 0x7C: ("dotlessj", "ȷ", None),
    0x7D: ("weierstrass", "℘", None),
    0x7E: ("vector", "⃗", KIND_ACCENT),  # \vec
    0x7F: ("tie", "͡", KIND_ACCENT),
}
for _i, _n in enumerate(_DIGIT_NAMES):          # old-style digits
    OML[0x30 + _i] = (_n + "oldstyle", str(_i), None)
for _c in _UC:
    OML[ord(_c)] = (_c, _c, None)
for _c in _LC:
    OML[ord(_c)] = (_c, _c, None)

# --------------------------------------------------------------------------
# OMS: cmsy (math symbols).  Calligraphic capitals (\mathcal) map to
# MATHEMATICAL SCRIPT capitals; see CAL_VARIANT for keeping them apart from
# rsfs (\mathscr) letters.

OMS = {
    0x00: ("minus", "−", None),
    0x01: ("periodcentered", "⋅", None),   # \cdot: DOT OPERATOR
    0x02: ("multiply", "×", None),
    0x03: ("asteriskmath", "∗", None),
    0x04: ("divide", "÷", None),
    0x05: ("diamondmath", "⋄", None),
    0x06: ("plusminus", "±", None),
    0x07: ("minusplus", "∓", None),
    0x08: ("circleplus", "⊕", None),
    0x09: ("circleminus", "⊖", None),
    0x0A: ("circlemultiply", "⊗", None),
    0x0B: ("circledivide", "⊘", None),
    0x0C: ("circledot", "⊙", None),
    0x0D: ("circlecopyrt", "◯", None),     # \bigcirc
    0x0E: ("openbullet", "∘", None),       # \circ
    0x0F: ("bullet", "•", None),           # \bullet
    0x10: ("equivasymptotic", "≍", None),  # \asymp
    0x11: ("equivalence", "≡", None),
    0x12: ("reflexsubset", "⊆", None),
    0x13: ("reflexsuperset", "⊇", None),
    0x14: ("lessequal", "≤", None),
    0x15: ("greaterequal", "≥", None),
    0x16: ("precedesequal", "⪯", None),    # \preceq
    0x17: ("followsequal", "⪰", None),     # \succeq
    0x18: ("similar", "∼", None),
    0x19: ("approxequal", "≈", None),
    0x1A: ("propersubset", "⊂", None),
    0x1B: ("propersuperset", "⊃", None),
    0x1C: ("lessmuch", "≪", None),
    0x1D: ("greatermuch", "≫", None),
    0x1E: ("precedes", "≺", None),
    0x1F: ("follows", "≻", None),
    0x20: ("arrowleft", "←", None),
    0x21: ("arrowright", "→", None),
    0x22: ("arrowup", "↑", None),
    0x23: ("arrowdown", "↓", None),
    0x24: ("arrowboth", "↔", None),
    0x25: ("arrownortheast", "↗", None),
    0x26: ("arrowsoutheast", "↘", None),
    0x27: ("similarequal", "≃", None),
    0x28: ("arrowdblleft", "⇐", None),
    0x29: ("arrowdblright", "⇒", None),
    0x2A: ("arrowdblup", "⇑", None),
    0x2B: ("arrowdbldown", "⇓", None),
    0x2C: ("arrowdblboth", "⇔", None),
    0x2D: ("arrownorthwest", "↖", None),
    0x2E: ("arrowsouthwest", "↙", None),
    0x2F: ("proportional", "∝", None),
    0x30: ("prime", "′", KIND_PRIME),
    0x31: ("infinity", "∞", None),
    0x32: ("element", "∈", None),
    0x33: ("owner", "∋", None),
    0x34: ("triangle", "△", None),
    0x35: ("triangleinv", "▽", None),
    0x36: ("negationslash", "̸", KIND_NEG),  # \not
    0x37: ("mapsto", "↦", KIND_MAPSTO),      # \mapstochar
    0x38: ("universal", "∀", None),
    0x39: ("existential", "∃", None),
    0x3A: ("logicalnot", "¬", None),
    0x3B: ("emptyset", "∅", None),
    0x3C: ("Rfractur", "ℜ", None),
    0x3D: ("Ifractur", "ℑ", None),
    0x3E: ("latticetop", "⊤", None),
    0x3F: ("perpendicular", "⊥", None),
    0x40: ("aleph", "ℵ", None),
    0x5B: ("union", "∪", None),
    0x5C: ("intersection", "∩", None),
    0x5D: ("unionmulti", "⊎", None),
    0x5E: ("logicaland", "∧", None),
    0x5F: ("logicalor", "∨", None),
    0x60: ("turnstileleft", "⊢", None),
    0x61: ("turnstileright", "⊣", None),
    0x62: ("floorleft", "⌊", None),
    0x63: ("floorright", "⌋", None),
    0x64: ("ceilingleft", "⌈", None),
    0x65: ("ceilingright", "⌉", None),
    0x66: ("braceleft", "{", None),
    0x67: ("braceright", "}", None),
    0x68: ("angbracketleft", "⟨", None),
    0x69: ("angbracketright", "⟩", None),
    0x6A: ("bar", "|", None),
    0x6B: ("bardbl", "‖", None),           # \| (norm bars)
    0x6C: ("arrowbothv", "↕", None),
    0x6D: ("arrowdblbothv", "⇕", None),
    0x6E: ("backslash", "∖", None),        # \setminus / \backslash
    0x6F: ("wreathproduct", "≀", None),
    0x70: ("radical", "√", KIND_RADICAL),
    0x71: ("coproduct", "⨿", None),        # \amalg
    0x72: ("nabla", "∇", None),
    0x73: ("integral", "∫", None),         # \smallint
    0x74: ("unionsq", "⊔", None),
    0x75: ("intersectionsq", "⊓", None),
    0x76: ("subsetsqequal", "⊑", None),
    0x77: ("supersetsqequal", "⊒", None),
    0x78: ("section", "§", None),
    0x79: ("dagger", "†", None),
    0x7A: ("daggerdbl", "‡", None),
    0x7B: ("paragraph", "¶", None),
    0x7C: ("club", "♣", None),
    0x7D: ("diamond", "♢", None),
    0x7E: ("heart", "♡", None),
    0x7F: ("spade", "♠", None),
}
for _c in _UC:
    OMS[ord(_c)] = (_c, script(_c), None)

# --------------------------------------------------------------------------
# OMX: cmex (math extension).  Sized delimiters map to the plain delimiter;
# extensible pieces map to the Unicode bracket pieces (U+239B-U+23AD), which
# the extractor reassembles into one delimiter; big operators map to the
# n-ary operators.  The second field of a piece tuple is (delimiter, role).

OMX_PIECES = {}   # code -> (base delimiter, role in {"top","mid","bot","ext"})

OMX = {}


def _omx(code, name, uni, kind=None):
    OMX[code] = (name, uni, kind)


for _code, _name, _uni in [
        (0x00, "parenleftbig", "("), (0x01, "parenrightbig", ")"),
        (0x02, "bracketleftbig", "["), (0x03, "bracketrightbig", "]"),
        (0x04, "floorleftbig", "⌊"), (0x05, "floorrightbig", "⌋"),
        (0x06, "ceilingleftbig", "⌈"), (0x07, "ceilingrightbig", "⌉"),
        (0x08, "braceleftbig", "{"), (0x09, "bracerightbig", "}"),
        (0x0A, "angbracketleftbig", "⟨"), (0x0B, "angbracketrightbig", "⟩"),
        (0x0E, "slashbig", "/"), (0x0F, "backslashbig", "∖"),
        (0x10, "parenleftBig", "("), (0x11, "parenrightBig", ")"),
        (0x12, "parenleftbigg", "("), (0x13, "parenrightbigg", ")"),
        (0x14, "bracketleftbigg", "["), (0x15, "bracketrightbigg", "]"),
        (0x16, "floorleftbigg", "⌊"), (0x17, "floorrightbigg", "⌋"),
        (0x18, "ceilingleftbigg", "⌈"), (0x19, "ceilingrightbigg", "⌉"),
        (0x1A, "braceleftbigg", "{"), (0x1B, "bracerightbigg", "}"),
        (0x1C, "angbracketleftbigg", "⟨"), (0x1D, "angbracketrightbigg", "⟩"),
        (0x1E, "slashbigg", "/"), (0x1F, "backslashbigg", "∖"),
        (0x20, "parenleftBigg", "("), (0x21, "parenrightBigg", ")"),
        (0x22, "bracketleftBigg", "["), (0x23, "bracketrightBigg", "]"),
        (0x24, "floorleftBigg", "⌊"), (0x25, "floorrightBigg", "⌋"),
        (0x26, "ceilingleftBigg", "⌈"), (0x27, "ceilingrightBigg", "⌉"),
        (0x28, "braceleftBigg", "{"), (0x29, "bracerightBigg", "}"),
        (0x2A, "angbracketleftBigg", "⟨"), (0x2B, "angbracketrightBigg", "⟩"),
        (0x2C, "slashBigg", "/"), (0x2D, "backslashBigg", "∖"),
        (0x2E, "slashBig", "/"), (0x2F, "backslashBig", "∖"),
        (0x44, "angbracketleftBig", "⟨"), (0x45, "angbracketrightBig", "⟩"),
        (0x68, "bracketleftBig", "["), (0x69, "bracketrightBig", "]"),
        (0x6A, "floorleftBig", "⌊"), (0x6B, "floorrightBig", "⌋"),
        (0x6C, "ceilingleftBig", "⌈"), (0x6D, "ceilingrightBig", "⌉"),
        (0x6E, "braceleftBig", "{"), (0x6F, "bracerightBig", "}")]:
    _omx(_code, _name, _uni, KIND_DELIM)

for _code, _name, _uni, _base, _role in [
        (0x0C, "vextendsingle", "⏐", "|", "ext"),
        (0x0D, "vextenddouble", "‖", "‖", "ext"),
        (0x30, "parenlefttp", "⎛", "(", "top"),
        (0x31, "parenrighttp", "⎞", ")", "top"),
        (0x32, "bracketlefttp", "⎡", "[", "top"),
        (0x33, "bracketrighttp", "⎤", "]", "top"),
        (0x34, "bracketleftbt", "⎣", "[", "bot"),
        (0x35, "bracketrightbt", "⎦", "]", "bot"),
        (0x36, "bracketleftex", "⎢", "[", "ext"),
        (0x37, "bracketrightex", "⎥", "]", "ext"),
        (0x38, "bracelefttp", "⎧", "{", "top"),
        (0x39, "bracerighttp", "⎫", "}", "top"),
        (0x3A, "braceleftbt", "⎩", "{", "bot"),
        (0x3B, "bracerightbt", "⎭", "}", "bot"),
        (0x3C, "braceleftmid", "⎨", "{", "mid"),
        (0x3D, "bracerightmid", "⎬", "}", "mid"),
        (0x3E, "braceex", "⎪", "{}", "ext"),   # shared by both braces
        (0x3F, "arrowvertex", "⏐", "↕", "ext"),
        (0x40, "parenleftbt", "⎝", "(", "bot"),
        (0x41, "parenrightbt", "⎠", ")", "bot"),
        (0x42, "parenleftex", "⎜", "(", "ext"),
        (0x43, "parenrightex", "⎟", ")", "ext"),
        (0x74, "radicalbt", "⎷", "√", "bot"),
        (0x75, "radicalvertex", "⏐", "√", "ext"),
        (0x76, "radicaltp", "┌", "√", "top"),
        (0x77, "arrowvertexdbl", "‖", "⇕", "ext"),
        (0x78, "arrowtp", "↑", "↑", "top"),
        (0x79, "arrowbt", "↓", "↓", "bot"),
        (0x7E, "arrowdbltp", "⇑", "⇑", "top"),
        (0x7F, "arrowdblbt", "⇓", "⇓", "bot")]:
    _omx(_code, _name, _uni, KIND_PIECE)
    OMX_PIECES[_code] = (_base, _role)

for _code, _name, _uni in [
        (0x46, "unionsqtext", "⨆"), (0x47, "unionsqdisplay", "⨆"),
        (0x48, "contintegraltext", "∮"), (0x49, "contintegraldisplay", "∮"),
        (0x4A, "circledottext", "⨀"), (0x4B, "circledotdisplay", "⨀"),
        (0x4C, "circleplustext", "⨁"), (0x4D, "circleplusdisplay", "⨁"),
        (0x4E, "circlemultiplytext", "⨂"), (0x4F, "circlemultiplydisplay", "⨂"),
        (0x50, "summationtext", "∑"), (0x51, "producttext", "∏"),
        (0x52, "integraltext", "∫"), (0x53, "uniontext", "⋃"),
        (0x54, "intersectiontext", "⋂"), (0x55, "unionmultitext", "⨄"),
        (0x56, "logicalandtext", "⋀"), (0x57, "logicalortext", "⋁"),
        (0x58, "summationdisplay", "∑"), (0x59, "productdisplay", "∏"),
        (0x5A, "integraldisplay", "∫"), (0x5B, "uniondisplay", "⋃"),
        (0x5C, "intersectiondisplay", "⋂"), (0x5D, "unionmultidisplay", "⨄"),
        (0x5E, "logicalanddisplay", "⋀"), (0x5F, "logicalordisplay", "⋁"),
        (0x60, "coproducttext", "∐"), (0x61, "coproductdisplay", "∐")]:
    _omx(_code, _name, _uni, KIND_BIGOP)

for _code, _name, _uni in [
        (0x62, "hatwide", "̂"), (0x63, "hatwider", "̂"),
        (0x64, "hatwidest", "̂"), (0x65, "tildewide", "̃"),
        (0x66, "tildewider", "̃"), (0x67, "tildewidest", "̃")]:
    _omx(_code, _name, _uni, KIND_WIDE_ACCENT)

for _code, _name in [(0x70, "radicalbig"), (0x71, "radicalBig"),
                     (0x72, "radicalbigg"), (0x73, "radicalBigg")]:
    _omx(_code, _name, "√", KIND_RADICAL)

# horizontal brace tips of \overbrace / \underbrace: drawn, not read
for _code, _name in [(0x7A, "bracehtipdownleft"), (0x7B, "bracehtipdownright"),
                     (0x7C, "bracehtipupleft"), (0x7D, "bracehtipupright")]:
    _omx(_code, _name, "", None)

# --------------------------------------------------------------------------
# U encoding of msbm (AMS symbol font B): amssymb.sty slot assignments.

MSBM = {
    0x00: ("lessornotequal", "≨︀", None),      # \lvertneqq
    0x01: ("greaterornotequal", "≩︀", None),   # \gvertneqq
    0x02: ("notlessequal", "≰", None),
    0x03: ("notgreaterequal", "≱", None),
    0x04: ("notless", "≮", None),
    0x05: ("notgreater", "≯", None),
    0x06: ("notprecedes", "⊀", None),
    0x07: ("notfollows", "⊁", None),
    0x08: ("lessornotdbleql", "≨", None),           # \lneqq
    0x09: ("greaterornotdbleql", "≩", None),        # \gneqq
    0x0A: ("notlessorslnteql", "⩽̸", None),    # \nleqslant
    0x0B: ("notgreaterorslnteql", "⩾̸", None), # \ngeqslant
    0x0C: ("lessnotequal", "⪇", None),              # \lneq
    0x0D: ("greaternotequal", "⪈", None),           # \gneq
    0x0E: ("notprecedesoreql", "⪯̸", None),    # \npreceq
    0x0F: ("notfollowsoreql", "⪰̸", None),     # \nsucceq
    0x10: ("precedeornoteqvlnt", "⋨", None),        # \precnsim
    0x11: ("followornoteqvlnt", "⋩", None),         # \succnsim
    0x12: ("lessornotsimilar", "⋦", None),          # \lnsim
    0x13: ("greaterornotsimilar", "⋧", None),       # \gnsim
    0x14: ("notlessdblequal", "≦̸", None),     # \nleqq
    0x15: ("notgreaterdblequal", "≧̸", None),  # \ngeqq
    0x16: ("precedenotslnteql", "⪵", None),         # \precneqq
    0x17: ("follownotslnteql", "⪶", None),          # \succneqq
    0x18: ("precedenotdbleqv", "⪹", None),          # \precnapprox
    0x19: ("follownotdbleqv", "⪺", None),           # \succnapprox
    0x1A: ("lessnotdblequal", "⪉", None),           # \lnapprox
    0x1B: ("greaternotdblequal", "⪊", None),        # \gnapprox
    0x1C: ("notsimilar", "≁", None),                # \nsim
    0x1D: ("notapproxequal", "≇", None),            # \ncong
    0x1E: ("upslope", "╱", None),                   # \diagup
    0x1F: ("downslope", "╲", None),                 # \diagdown
    0x20: ("notsubsetoreql", "⊊︀", None),      # \varsubsetneq
    0x21: ("notsupersetoreql", "⊋︀", None),    # \varsupsetneq
    0x22: ("notsubsetordbleql", "⫅̸", None),   # \nsubseteqq
    0x23: ("notsupersetordbleql", "⫆̸", None), # \nsupseteqq
    0x24: ("subsetornotdbleql", "⫋", None),         # \subsetneqq
    0x25: ("supersetornotdbleql", "⫌", None),       # \supsetneqq
    0x26: ("subsetornoteql", "⫋︀", None),      # \varsubsetneqq
    0x27: ("supersetornoteql", "⫌︀", None),    # \varsupsetneqq
    0x28: ("subsetnoteql", "⊊", None),              # \subsetneq
    0x29: ("supersetnoteql", "⊋", None),            # \supsetneq
    0x2A: ("notsubseteql", "⊈", None),              # \nsubseteq
    0x2B: ("notsupersetequal", "⊉", None),          # \nsupseteq
    0x2C: ("notparallel", "∦", None),               # \nparallel
    0x2D: ("notbar", "∤", None),                    # \nmid
    0x2E: ("notshortbar", "∤", None),               # \nshortmid
    0x2F: ("notshortparallel", "∦", None),          # \nshortparallel
    0x30: ("notturnstile", "⊬", None),              # \nvdash
    0x31: ("notforces", "⊮", None),                 # \nVdash
    0x32: ("notsatisfies", "⊭", None),              # \nvDash
    0x33: ("notforcesextra", "⊯", None),            # \nVDash
    0x34: ("nottrianglerightequal", "⋭", None),
    0x35: ("nottriangleleftequal", "⋬", None),
    0x36: ("nottriangleleft", "⋪", None),
    0x37: ("nottriangleright", "⋫", None),
    0x38: ("notarrowleft", "↚", None),
    0x39: ("notarrowright", "↛", None),
    0x3A: ("notdblarrowleft", "⇍", None),
    0x3B: ("notdblarrowright", "⇏", None),
    0x3C: ("notdblarrowboth", "⇎", None),
    0x3D: ("notarrowboth", "↮", None),
    0x3E: ("dividemultiply", "⋇", None),            # \divideontimes
    0x3F: ("emptyset", "∅", None),                  # \varnothing
    0x40: ("notexistential", "∄", None),
    0x5B: ("hatwide", "̂", KIND_WIDE_ACCENT),
    0x5C: ("hatwider", "̂", KIND_WIDE_ACCENT),
    0x5D: ("tildewide", "̃", KIND_WIDE_ACCENT),
    0x5E: ("tildewider", "̃", KIND_WIDE_ACCENT),
    0x60: ("Finv", "Ⅎ", None),
    0x61: ("Gmir", "⅁", None),                      # \Game
    0x66: ("Omegainv", "℧", None),                  # \mho
    0x67: ("eth", "ð", None),
    0x68: ("equalorsimilar", "≂", None),            # \eqsim
    0x69: ("beth", "ℶ", None),
    0x6A: ("gimel", "ℷ", None),
    0x6B: ("daleth", "ℸ", None),
    0x6C: ("lessdot", "⋖", None),
    0x6D: ("greaterdot", "⋗", None),
    0x6E: ("multicloseleft", "⋉", None),            # \ltimes
    0x6F: ("multicloseright", "⋊", None),           # \rtimes
    0x70: ("barshort", "∣", None),                  # \shortmid
    0x71: ("parallelshort", "∥", None),             # \shortparallel
    0x72: ("integerdivide", "∖", None),             # \smallsetminus
    0x73: ("similar", "∼", None),                   # \thicksim
    0x74: ("approxequal", "≈", None),               # \thickapprox
    0x75: ("approxorequal", "≊", None),             # \approxeq
    0x76: ("followsorequal", "⪸", None),            # \succapprox
    0x77: ("precedesorequal", "⪷", None),           # \precapprox
    0x78: ("archleftdown", "↶", None),              # \curvearrowleft
    0x79: ("archrightdown", "↷", None),             # \curvearrowright
    0x7A: ("digamma", "ϝ", None),
    0x7B: ("kappa", "ϰ", None),                     # \varkappa
    0x7C: ("k", "\U0001D55C", None),                     # \Bbbk
    0x7D: ("planckover2pi", "ℏ", None),             # \hslash
    0x7E: ("planckover2pi1", "ℏ", None),            # \hbar (amsfonts)
    0x7F: ("epsiloninv", "϶", None),                # \backepsilon
}
for _c in _UC:
    MSBM[ord(_c)] = (_c, doublestruck(_c), None)

# --------------------------------------------------------------------------
# U encoding of msam (AMS symbol font A): amssymb.sty slot assignments.

MSAM = {
    0x00: ("squaredot", "⊡", None), 0x01: ("squareplus", "⊞", None),
    0x02: ("squaremultiply", "⊠", None), 0x03: ("square", "□", None),
    0x04: ("squaresolid", "■", None), 0x05: ("squaresmallsolid", "▪", None),
    0x06: ("diamond", "◊", None), 0x07: ("diamondsolid", "⧫", None),
    0x08: ("clockwise", "↻", None), 0x09: ("anticlockwise", "↺", None),
    0x0A: ("harpoonleftright", "⇌", None), 0x0B: ("harpoonrightleft", "⇋", None),
    0x0C: ("squareminus", "⊟", None), 0x0D: ("forces", "⊩", None),
    0x0E: ("forcesbar", "⊪", None), 0x0F: ("satisfies", "⊨", None),
    0x10: ("dblarrowheadright", "↠", None), 0x11: ("dblarrowheadleft", "↞", None),
    0x12: ("dblarrowleft", "⇇", None), 0x13: ("dblarrowright", "⇉", None),
    0x14: ("dblarrowup", "⇈", None), 0x15: ("dblarrowdwn", "⇊", None),
    0x16: ("harpoonupright", "↾", None), 0x17: ("harpoondownright", "⇂", None),
    0x18: ("harpoonupleft", "↿", None), 0x19: ("harpoondownleft", "⇃", None),
    0x1A: ("arrowtailright", "↣", None), 0x1B: ("arrowtailleft", "↢", None),
    0x1C: ("arrowparrleftright", "⇆", None), 0x1D: ("arrowparrrightleft", "⇄", None),
    0x1E: ("shiftleft", "↰", None), 0x1F: ("shiftright", "↱", None),
    0x20: ("squiggleright", "⇝", None), 0x21: ("squiggleleftright", "↭", None),
    0x22: ("curlyleft", "↫", None), 0x23: ("curlyright", "↬", None),
    0x24: ("circleequal", "≗", None), 0x25: ("followsorequal", "≿", None),
    0x26: ("greaterorsimilar", "≳", None), 0x27: ("greaterorapproxeql", "⪆", None),
    0x28: ("multimap", "⊸", None), 0x29: ("therefore", "∴", None),
    0x2A: ("because", "∵", None), 0x2B: ("equalsdots", "≑", None),
    0x2C: ("defines", "≜", None), 0x2D: ("precedesorequal", "≾", None),
    0x2E: ("lessorsimilar", "≲", None), 0x2F: ("lessorapproxeql", "⪅", None),
    0x30: ("equalorless", "⪕", None), 0x31: ("equalorgreater", "⪖", None),
    0x32: ("equalorprecedes", "⋞", None), 0x33: ("equalorfollows", "⋟", None),
    0x34: ("precedesorcurly", "≼", None), 0x35: ("lessdblequal", "≦", None),
    0x36: ("lessorequalslant", "⩽", None), 0x37: ("lessorgreater", "≶", None),
    0x38: ("primereverse", "‵", None), 0x39: ("axisshort", "−", None),
    0x3A: ("equaldotrightleft", "≓", None), 0x3B: ("equaldotleftright", "≒", None),
    0x3C: ("followsorcurly", "≽", None), 0x3D: ("greaterdblequal", "≧", None),
    0x3E: ("greaterorequalslant", "⩾", None), 0x3F: ("greaterorless", "≷", None),
    0x40: ("squareimage", "⊏", None), 0x41: ("squareoriginal", "⊐", None),
    0x42: ("triangleright", "⊳", None), 0x43: ("triangleleft", "⊲", None),
    0x44: ("trianglerightequal", "⊵", None), 0x45: ("triangleleftequal", "⊴", None),
    0x46: ("star", "★", None), 0x47: ("between", "≬", None),
    0x48: ("triangledownsld", "▼", None), 0x49: ("trianglerightsld", "▶", None),
    0x4A: ("triangleleftsld", "◀", None), 0x4B: ("arrowaxisright", "→", None),
    0x4C: ("arrowaxisleft", "←", None), 0x4D: ("triangle", "△", None),
    0x4E: ("trianglesolid", "▲", None), 0x4F: ("triangleinv", "▽", None),
    0x50: ("ringinequal", "≖", None), 0x51: ("lessequalgreater", "⋚", None),
    0x52: ("greaterlessequal", "⋛", None), 0x53: ("lessdbleqlgreater", "⪋", None),
    0x54: ("greaterdbleqlless", "⪌", None), 0x55: ("Yen", "¥", None),
    0x56: ("arrowtripleright", "⇛", None), 0x57: ("arrowtripleleft", "⇚", None),
    0x58: ("check", "✓", None), 0x59: ("orunderscore", "⊻", None),
    0x5A: ("nand", "⊼", None), 0x5B: ("perpcorrespond", "⩞", None),
    0x5C: ("angle", "∠", None), 0x5D: ("measuredangle", "∡", None),
    0x5E: ("sphericalangle", "∢", None), 0x5F: ("proportional", "∝", None),
    0x60: ("smile", "⌣", None), 0x61: ("frown", "⌢", None),
    0x62: ("subsetdbl", "⋐", None), 0x63: ("supersetdbl", "⋑", None),
    0x64: ("uniondbl", "⋓", None), 0x65: ("intersectiondbl", "⋒", None),
    0x66: ("uprise", "⋏", None), 0x67: ("downfall", "⋎", None),
    0x68: ("multiopenleft", "⋋", None), 0x69: ("multiopenright", "⋌", None),
    0x6A: ("subsetdblequal", "⫅", None), 0x6B: ("supersetdblequal", "⫆", None),
    0x6C: ("difference", "≏", None), 0x6D: ("geomequivalent", "≎", None),
    0x6E: ("muchless", "⋘", None), 0x6F: ("muchgreater", "⋙", None),
    0x70: ("rightanglenw", "⌜", None), 0x71: ("rightanglene", "⌝", None),
    0x72: ("circleR", "®", None), 0x73: ("circleS", "Ⓢ", None),
    0x74: ("fork", "⋔", None), 0x75: ("dotplus", "∔", None),
    0x76: ("revsimilar", "∽", None), 0x77: ("revasymptequal", "⋍", None),
    0x78: ("rightanglesw", "⌞", None), 0x79: ("rightanglese", "⌟", None),
    0x7A: ("maltesecross", "✠", None), 0x7B: ("complement", "∁", None),
    0x7C: ("intercal", "⊺", None), 0x7D: ("circlering", "⊚", None),
    0x7E: ("circleasterisk", "⊛", None), 0x7F: ("circleminus", "⊝", None),
}

# --------------------------------------------------------------------------
# OT1: cmr, cmbx, cmss.  Only used in math in these documents (the text font
# is Latin Modern), so accents are math accents.

OT1 = {
    0x00: ("Gamma", "Γ", None), 0x01: ("Delta", "Δ", None),
    0x02: ("Theta", "Θ", None), 0x03: ("Lambda", "Λ", None),
    0x04: ("Xi", "Ξ", None), 0x05: ("Pi", "Π", None),
    0x06: ("Sigma", "Σ", None), 0x07: ("Upsilon", "Υ", None),
    0x08: ("Phi", "Φ", None), 0x09: ("Psi", "Ψ", None),
    0x0A: ("Omega", "Ω", None),
    0x0B: ("ff", "ff", None), 0x0C: ("fi", "fi", None), 0x0D: ("fl", "fl", None),
    0x0E: ("ffi", "ffi", None), 0x0F: ("ffl", "ffl", None),
    0x10: ("dotlessi", "ı", None), 0x11: ("dotlessj", "ȷ", None),
    0x12: ("grave", "̀", KIND_ACCENT), 0x13: ("acute", "́", KIND_ACCENT),
    0x14: ("caron", "̌", KIND_ACCENT), 0x15: ("breve", "̆", KIND_ACCENT),
    0x16: ("macron", "̄", KIND_ACCENT), 0x17: ("ring", "̊", KIND_ACCENT),
    0x18: ("cedilla", "̧", KIND_ACCENT),
    0x19: ("germandbls", "ß", None), 0x1A: ("ae", "æ", None),
    0x1B: ("oe", "œ", None), 0x1C: ("oslash", "ø", None),
    0x1D: ("AE", "Æ", None), 0x1E: ("OE", "Œ", None),
    0x1F: ("Oslash", "Ø", None), 0x20: ("suppress", "", None),
    0x21: ("exclam", "!", None), 0x22: ("quotedblright", "”", None),
    0x23: ("numbersign", "#", None), 0x24: ("dollar", "$", None),
    0x25: ("percent", "%", None), 0x26: ("ampersand", "&", None),
    0x27: ("quoteright", "’", None), 0x28: ("parenleft", "(", None),
    0x29: ("parenright", ")", None), 0x2A: ("asterisk", "*", None),
    0x2B: ("plus", "+", None), 0x2C: ("comma", ",", None),
    0x2D: ("hyphen", "-", None), 0x2E: ("period", ".", None),
    0x2F: ("slash", "/", None), 0x3A: ("colon", ":", None),
    0x3B: ("semicolon", ";", None), 0x3C: ("exclamdown", "¡", None),
    0x3D: ("equal", "=", None), 0x3E: ("questiondown", "¿", None),
    0x3F: ("question", "?", None), 0x40: ("at", "@", None),
    0x5B: ("bracketleft", "[", None), 0x5C: ("quotedblleft", "“", None),
    0x5D: ("bracketright", "]", None),
    0x5E: ("circumflex", "̂", KIND_ACCENT),   # \hat
    0x5F: ("dotaccent", "̇", KIND_ACCENT),    # \dot
    0x60: ("quoteleft", "‘", None),
    0x7B: ("endash", "–", None), 0x7C: ("emdash", "—", None),
    0x7D: ("hungarumlaut", "̋", KIND_ACCENT),
    0x7E: ("tilde", "̃", KIND_ACCENT),        # \tilde
    0x7F: ("dieresis", "̈", KIND_ACCENT),     # \ddot
}
for _i, _n in enumerate(_DIGIT_NAMES):
    OT1[0x30 + _i] = (_n, str(_i), None)
for _c in _UC:
    OT1[ord(_c)] = (_c, _c, None)
for _c in _LC:
    OT1[ord(_c)] = (_c, _c, None)


def _restyle(table, fn, digits=False):
    out = {}
    for code, (name, uni, kind) in table.items():
        if len(uni) == 1 and (uni.isascii() and uni.isalpha()):
            uni = fn(uni)
        elif digits and len(uni) == 1 and uni.isdigit():
            uni = fn(uni)
        out[code] = (name, uni, kind)
    return out


OT1_BOLD = _restyle(OT1, bold, digits=True)   # cmbx used as \mathbf (letters and digits)
OT1_SANS = _restyle(OT1, sansserif)     # cmss used as \mathsf
OML_BOLD = _restyle(OML, bolditalic)    # cmmib (\boldsymbol on letters)
OMS_BOLD = dict(OMS)                    # cmbsy (\boldsymbol on symbols)
OMS_BOLD[0x72] = ("nabla", "\U0001D6C1", None)  # bold nabla

# Euler Fraktur: letters at ASCII slots, digits and punctuation plain.
EUFM = {}
for _c in _UC + _LC:
    EUFM[ord(_c)] = (_c, fraktur(_c), None)
for _i, _n in enumerate(_DIGIT_NAMES):
    EUFM[0x30 + _i] = (_n, str(_i), None)
for _code, _name, _uni in [(0x21, "exclam", "!"), (0x26, "ampersand", "&"),
                           (0x27, "quoteright", "’"), (0x28, "parenleft", "("),
                           (0x29, "parenright", ")"), (0x2A, "asterisk", "*"),
                           (0x2B, "plus", "+"), (0x2C, "comma", ","),
                           (0x2D, "hyphen", "-"), (0x2E, "period", "."),
                           (0x2F, "slash", "/"), (0x3A, "colon", ":"),
                           (0x3B, "semicolon", ";"), (0x3D, "equal", "="),
                           (0x3F, "question", "?"), (0x5B, "bracketleft", "["),
                           (0x5D, "bracketright", "]")]:
    EUFM[_code] = (_name, _uni, None)

# rsfs (\mathscr): capitals.  CAL_VARIANT / SCR_VARIANT are appended to the
# script capitals of cmsy (\mathcal) and rsfs (\mathscr) respectively.  Unicode
# 14 standardized variation sequences: U+FE00 = chancery (\mathcal style),
# U+FE01 = roundhand (\mathscr style).  The extractor sets them (see
# extract.py); they are invisible in most renderers.
RSFS = {}
for _c in _UC:
    RSFS[ord(_c)] = (_c, script(_c), None)
CAL_VARIANT = ""
SCR_VARIANT = "︁"

# --------------------------------------------------------------------------
# font-name prefix -> (table, family tag).  Longest prefix wins.

FONT_TABLES = [
    ("CMMIB", OML_BOLD, "oml"),
    ("CMMI", OML, "oml"),
    ("CMBSY", OMS_BOLD, "oms"),
    ("CMSY", OMS, "oms"),
    ("CMEX", OMX, "omx"),
    ("MSBM", MSBM, "msbm"),
    ("MSAM", MSAM, "msam"),
    ("EUFM", EUFM, "frak"),
    ("rsfs", RSFS, "rsfs"),
    ("CMBX", OT1_BOLD, "ot1"),
    ("CMSS", OT1_SANS, "ot1"),
    ("CMR", OT1, "ot1"),
]


def table_for_font(fontname):
    """Return (table, family) for a base font name such as 'CMMI10'."""
    best = None
    for prefix, table, fam in FONT_TABLES:
        if fontname.startswith(prefix):
            if best is None or len(prefix) > len(best[0]):
                best = (prefix, table, fam)
    if best is None:
        return None, None
    rest = fontname[len(best[0]):]
    if rest and not rest[0].isdigit():
        return None, None          # e.g. CMSS vs CMSSBX would need care
    return best[1], best[2]


# --------------------------------------------------------------------------
# Composition rules used by the extractor.

# \not (OMS 0x36) followed by a relation -> precomposed negation.
NEGATIONS = {
    "=": "≠", "≡": "≢", "∈": "∉", "∋": "∌",
    "<": "≮", ">": "≯", "≤": "≰", "≥": "≱",
    "⊂": "⊄", "⊃": "⊅", "⊆": "⊈", "⊇": "⊉",
    "∼": "≁", "≃": "≄", "≈": "≉", "≍": "≭",
    "≺": "⊀", "≻": "⊁", "⪯": "⋠", "⪰": "⋡",
    "⊑": "⋢", "⊒": "⋣", "|": "∤", "∣": "∤",
    "‖": "∦", "∥": "∦", "→": "↛", "←": "↚",
    "↔": "↮", "⇒": "⇏", "⇐": "⇍", "⇔": "⇎",
    "∃": "∄", "⊢": "⊬", "≅": "≇", "≲": "≴",
    "≳": "≵",
}

# Ligatures of the text fonts.
LIGATURES = {"ﬀ": "ff", "ﬁ": "fi", "ﬂ": "fl", "ﬃ": "ffi",
             "ﬄ": "ffl", "ﬅ": "st", "ﬆ": "st"}

# Spacing (non-combining) forms used when an accent cannot be attached.
ACCENT_SPACING = {"̀": "`", "́": "´", "̌": "ˇ",
                  "̆": "˘", "̄": "¯", "̊": "˚",
                  "̧": "¸", "̂": "^", "̇": "˙",
                  "̋": "˝", "̃": "~", "̈": "¨",
                  "⃗": "⃗", "͡": "͡"}

import Coder_Macros
public import JSON
public import JSON_Macros

extension OneSignal {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LanguageStringMap: Hashable, Sendable, JSON.Coded {
        public var en: String?
        public var ar: String?
        public var bs: String?
        public var bg: String?
        public var ca: String?
        @Named("zh-Hans")
        public var zhHans: String?
        @Named("zh-Hant")
        public var zhHant: String?
        public var zh: String?
        public var hr: String?
        public var cs: String?
        public var da: String?
        public var nl: String?
        public var et: String?
        public var fi: String?
        public var fr: String?
        public var ka: String?
        public var de: String?
        public var el: String?
        public var hi: String?
        public var he: String?
        public var hu: String?
        public var id: String?
        public var it: String?
        public var ja: String?
        public var ko: String?
        public var lv: String?
        public var lt: String?
        public var ms: String?
        public var nb: String?
        public var pl: String?
        public var fa: String?
        public var pt: String?
        public var pa: String?
        public var ro: String?
        public var ru: String?
        public var sr: String?
        public var sk: String?
        public var es: String?
        public var sv: String?
        public var th: String?
        public var tr: String?
        public var uk: String?
        public var vi: String?

        public init(
            en: String? = nil,
            ar: String? = nil,
            bs: String? = nil,
            bg: String? = nil,
            ca: String? = nil,
            zhHans: String? = nil,
            zhHant: String? = nil,
            zh: String? = nil,
            hr: String? = nil,
            cs: String? = nil,
            da: String? = nil,
            nl: String? = nil,
            et: String? = nil,
            fi: String? = nil,
            fr: String? = nil,
            ka: String? = nil,
            de: String? = nil,
            el: String? = nil,
            hi: String? = nil,
            he: String? = nil,
            hu: String? = nil,
            id: String? = nil,
            it: String? = nil,
            ja: String? = nil,
            ko: String? = nil,
            lv: String? = nil,
            lt: String? = nil,
            ms: String? = nil,
            nb: String? = nil,
            pl: String? = nil,
            fa: String? = nil,
            pt: String? = nil,
            pa: String? = nil,
            ro: String? = nil,
            ru: String? = nil,
            sr: String? = nil,
            sk: String? = nil,
            es: String? = nil,
            sv: String? = nil,
            th: String? = nil,
            tr: String? = nil,
            uk: String? = nil,
            vi: String? = nil
        ) {
            self.en = en
            self.ar = ar
            self.bs = bs
            self.bg = bg
            self.ca = ca
            self.zhHans = zhHans
            self.zhHant = zhHant
            self.zh = zh
            self.hr = hr
            self.cs = cs
            self.da = da
            self.nl = nl
            self.et = et
            self.fi = fi
            self.fr = fr
            self.ka = ka
            self.de = de
            self.el = el
            self.hi = hi
            self.he = he
            self.hu = hu
            self.id = id
            self.it = it
            self.ja = ja
            self.ko = ko
            self.lv = lv
            self.lt = lt
            self.ms = ms
            self.nb = nb
            self.pl = pl
            self.fa = fa
            self.pt = pt
            self.pa = pa
            self.ro = ro
            self.ru = ru
            self.sr = sr
            self.sk = sk
            self.es = es
            self.sv = sv
            self.th = th
            self.tr = tr
            self.uk = uk
            self.vi = vi
        }
    }
}

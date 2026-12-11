Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023650;
	b=Ai7I127MnDP1gmcKAHFz7FMUxXLWh9cETsIJlbVte/eR46jzWwkmxmmQN/VV+IU/E0OG
	 0NTikiIIKK6+E9Op6nzu6tUmR8Ht3V78aubWWL2kLixL6bQX2YD3grLuqFFR9ayKu3ppa
	 Er0ibr9JsV0FcrJ3mEav8a4X0S9XdtT5y6escj2aUMB1MhqjWGRWb3cZMLF8ylGhNFsQP
	 aH4F3jDS+x1OZBYaPbRw7FvS8UtVd3ED46Ai2DNpnFvWvUDXTCK0U0CFcqMLbcNdkMiCs
	 sh1p4TtiegAyXHi8rO6CX7nEZeiyGDxCfusd81+d21fkH8v0PlLG4qxOPpmJeSCNfrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZxQE6k01Hwjbp00RJ4T28p+mUXXIFm4OpghSF1NWC5A=;
	b=GC2PgxlXo85qbWfMOKVGLfHqDY5HJ1Dc/wKS7MK0ovH796KszSte2KbDqbXD9PDDT2z+
	 WwtmvjkfuKZ6AclOk6vS45W20bLPYuizktqgvUOjVW5Ygtc/VRXPebWTg8hF/0kYrbvGB
	 XdYjG6f6SglUG0AJm5Z4ELDDYJPAg/k76pjUtmwNcbDkVHElQcbwnalpXAzQPNVOANUOa
	 hB+YILJdiVMuOaATK3pEdnF3MX57WbAdh8umUfLEyhIRxSEh0SvVyE9ohemSmE7iGw4AK
	 nye5LuBVd2ujYSL3R9NlO3za7htGVfDFUCFfPsgIPUPIIdyyS4OOAjsmRXTAr33DH7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P05Ei2ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A4BE606A31A;
	Fri, 11 Dec 2026 21:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P05Ei2ca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0F081F01563;
	Fri, 11 Dec 2026 21:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023649;
	bh=ZxQE6k01Hwjbp00RJ4T28p+mUXXIFm4OpghSF1NWC5A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P05Ei2cah3o7lIM29SgsfJxOlxXUl4Vbl2agLC7UGzvizrs6/IMD6Ev7ahSAXJYTD
	 5uzWpQkixeHWHB621apAdDwnPeVcA37uyEB1IcqVMuLWE4KrEhgP2qAW9T9mU7zyyj
	 NojA9lLlfw6Eyqmm0Mcyh4IQTpsiDh9fm+2WJL6bKb0La7C5e1COKiASSvby3e/DlN
	 Q7SoJ9sWiDhap7Jg3182IoRxl/Z4H0RLwtkOUh3G1Vx9jrTePw11qZpeBX+iMZuHrr
	 dy74ajFV4LdFAMw38lkrLRqeEpqFzYtW1bXEWQ7VwHyopk//t/DEXyIYnSreKAj3zT
	 3PzYhcWg0VebQ==
Message-ID: <sashiko-outbox-264603@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/18] lib/lz4: import upstream LZ4 sources verbatim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michal Wilczynski" <m.wilczynski@samsung.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, "Richard Henderson" <richard.henderson@linaro.org>, "Matt
 Turner" <mattst88@gmail.com>, "Magnus Lindholm" <linmag7@gmail.com>, "Russell
 King" <linux@armlinux.org.uk>, "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, "Alexander
 Gordeev" <agordeev@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org, "H.
 Peter Anvin" <hpa@zytor.com>, "Minchan Kim" <minchan@kernel.org>, "Sergey
 Senozhatsky" <senozhatsky@chromium.org>, "Jens Axboe" <axboe@kernel.dk>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-s390@vger.kernel.org, "Yann Collet" <yann.collet.73@gmail.com>, "Nick
 Terrell" <terrelln@meta.com>, "Gao Xiang" <xiang@kernel.org>, "Juhyung Park" <qkrwngud825@gmail.com>, "Chao
 Yu" <chao@kernel.org>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Eric Biggers" <ebiggers@kernel.org>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David Laight" <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, "Jaehoon
 Chung" <jh80.chung@samsung.com>, "Marek Szyprowski" <m.szyprowski@samsung.com>, linux-crypto@vger.kernel.org, linux-mm@kvack.org, "Jonathan
 Corbet" <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
In-Reply-To: <20261210-lz4-vendor-upstream-v4-6-3e06db958eee@samsung.com>
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210447eucas1p1b58a2338567ba43262317ee604df6902@eucas1p1.samsung.com>
 <20261210-lz4-vendor-upstream-v4-6-3e06db958eee@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 21:14:07 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] lib/lz4: pointer overflow check precedes MINMATCH in
  LZ4_decompress_generic()
- [Low] lib/lz4: missing SPDX-License-Identifier headers in imported
  upstream files
--

commit 582ca94a1f9125089e85dc8ec46ad0f96165c3a9
Author: Michal Wilczynski <m.wilczynski@samsung.com>

lib/lz4: import upstream LZ4 sources verbatim

This commit adds four unmodified upstream LZ4 v1.11.1 source and header
files under lib/lz4/upstream/ without wiring them into the build yet.

> diff --git a/lib/lz4/upstream/lz4.c b/lib/lz4/upstream/lz4.c
> new file mode 100644
> index 0000000000000..2ab4a114f1414
> --- /dev/null
> +++ b/lib/lz4/upstream/lz4.c
> @@ -0,0 +1,2955 @@
> +/*
> +   LZ4 - Fast LZ compression algorithm
> +   Copyright (c) Yann Collet. All rights reserved.
> +
> +   BSD 2-Clause License (http://www.opensource.org/licenses/bsd-license.=
php)

[Severity: Low]
All four imported files (lz4.c, lz4.h, lz4hc.c, and lz4hc.h) omit the
SPDX-License-Identifier tag required by
Documentation/process/license-rules.rst, and scripts/spdxexclude does
not exclude lib/lz4/upstream/.

This triggers SPDX_LICENSE_TAG warnings from scripts/checkpatch.pl and
failures in scripts/spdxcheck.py.

[ ... ]

> +            if (ml =3D=3D ML_MASK) {
> +                /* after match length extension bytes, at least 1 token =
+ LASTLITERALS literals must remain */
> +                size_t const addl =3D read_variable_length(&ip, iend - (=
1 + LASTLITERALS));
> +                if (addl =3D=3D rvl_error) {
> +                    DEBUGLOG(5, "error reading long match length");
> +                    goto _output_error;
> +                }
> +                ml +=3D addl;
> +                DEBUGLOG(7, "  long match length =3D=3D %u", (unsigned)m=
l + MINMATCH);
> +                if (unlikely((uptrval)(op)+ml<(uptrval)op)) { goto _outp=
ut_error; } /* overflow detection */
> +            }
> +            ml +=3D MINMATCH;
> +
> +            if (op + ml >=3D oend - FASTLOOP_SAFE_DISTANCE) {

[ ... ]

> +            if (ml =3D=3D ML_MASK) {
> +                /* after match length extension bytes, at least 1 token =
+ LASTLITERALS literals must remain */
> +                size_t const addl =3D read_variable_length(&ip, iend - (=
1 + LASTLITERALS));
> +                if (addl =3D=3D rvl_error) { goto _output_error; }
> +                ml +=3D addl;
> +                if (unlikely((uptrval)(op)+ml<(uptrval)op)) goto _output=
_error;   /* overflow detection */
> +            }
> +            ml +=3D MINMATCH;
> +
> +#if LZ4_FAST_DEC_LOOP
> +        safe_match_copy:
> +#endif
> +            /* literals copied, match fully decoded (ml includes MINMATC=
H), offset not validated yet */
> +            if ((checkOffset) && (unlikely(match + dictSize < lowPrefix)=
)) goto _offset_error;   /* Error : offset outside buffers */
> +
> +            /* end of block : the last LASTLITERALS bytes must be litera=
ls */
> +            assert(op <=3D oend);
> +            if (unlikely(op+ml > oend-LASTLITERALS)) {

[Severity: Medium]
Can op + ml wrap around after adding MINMATCH and bypass the output
bounds checks in LZ4_decompress_generic()?

Both the fast and safe decode loops check (uptrval)op + ml < (uptrval)op
before adding MINMATCH.  When dst sits near UINTPTR_MAX (such as a
vmalloc buffer on a 32-bit kernel), crafted 0xFF match-length bytes can
leave op + ml in [UINTPTR_MAX - 3, UINTPTR_MAX], wrapping it to 0..3.

The checks against oend - FASTLOOP_SAFE_DISTANCE, oend - LASTLITERALS,
and oend - MATCH_SAFEGUARD_DISTANCE then evaluate to false.  In
usingExtDict mode, LZ4_copyExtDictMatch() overflows dst with the huge
ml; in noDict mode, op wraps to 0..3 and triggers a NULL-page write.

Adding MINMATCH before the overflow check, or comparing ml directly
against (size_t)(oend - op), avoids the wraparound.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lz4-vendor=
-upstream-v4-0-3e06db958eee@samsung.com?part=3D6

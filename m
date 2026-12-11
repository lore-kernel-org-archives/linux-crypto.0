Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023652;
	b=dytFyaGBGNMmf9dAKtlDVdwnq6hOmBFUBqfPlnik0LyXbhz+p4utesVuRlQcw1nyJ2/Y
	 v8b1FQoZxPv6b2ReB55Rchi++uRQVuM/KYCDOdA0lnqJk4lDsxb1gWxAmRAuS5+roojZV
	 V/Bf2ROtQKJzZyRoxyLxjMAAOPDpOEUjGyGvW4DQ9lx3W1cPvEP5+nY5MCGbcKN9y2MTZ
	 gjJEZCRVSOh0iH2bY4UhYBkZWRw66lKtW/Nql3WTh0Ed38LSoCa+x+j3TSJgKPXkTEz8H
	 APtb/b0fuz9EJVVVhQK43nNFAEjJmoHIyhxKt2+s1XKFyZIKoFeXEjflWbWZ4EnqSXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5478jxQSnUe3ns8YbKw2oYnw+3sCaGpWauSd7hSrRP4=;
	b=5tQLInBZQjffrZYWCYK39o+dMLQ+cL148ulSW2Enl7mzzcDkUyY2RZHzC6V5c0EZAEcA
	 Euh2RuFMr45VTNhvtFwBDm/NV/67a8F5D0uPnAr+HAZs04o11KxMxYXgLCRoDYxhUXcUn
	 oKx3e9o428z0/BmP6wIXitfKTBY4Zv++JY4/y4NZr5hvlMGzf/zJcgrRwLk2llZDF7d65
	 ZnRpIudeRiWgg3AHZSJbwOvd9Jh21gKPB3TNZUWz/wtP8QaRlKHJQB9ZKTxWeCq+w2tHI
	 HtpFAmJRUIRiPKWOMawlV2wa5zkGrITwyQRBFuf+nFar+XZXz1bKaxNfl2LRtTQIzXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9hgMylD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7278D606A31A;
	Fri, 11 Dec 2026 21:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q9hgMylD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3EF1F01562;
	Fri, 11 Dec 2026 21:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023652;
	bh=5478jxQSnUe3ns8YbKw2oYnw+3sCaGpWauSd7hSrRP4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q9hgMylDvJqqfgWXD+TBJZ2uDgAaxHxvcloVQG0xCynXCd1HM9nWzaHvko+WOfI2+
	 LqJyr4XKgfRjS+7ect2MWmCnc0nBLxZQg6jyMODfpW0uK5WA93rr0GOxgSgfT146T5
	 6Bv58ceycNI1ihZqocC1h33Ujtg3ykGSh6kmZD2FBw58CxWzV8TI24cPZEUuL5WPpO
	 30JledYsw80WpyNoeDrecBEqSponTOOhF22AOsh9GJHcVjBWq3MqB7a1Iy41MQa8SD
	 iUA9eLKsTOGhF9u7h068R0nT8JPI0sKTh+krp+cyPs3u5ISs/a557RSjYhyWkPJkVG
	 QH8Z8Sqg/HaVg==
Message-ID: <sashiko-outbox-264610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 13/18] lib/lz4: switch the compressor to the vendored
 sources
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
In-Reply-To: <20261210-lz4-vendor-upstream-v4-13-3e06db958eee@samsung.com>
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210501eucas1p1eb4b4849b1b56e382abbf6d28bfbef2e@eucas1p1.samsung.com>
 <20261210-lz4-vendor-upstream-v4-13-3e06db958eee@samsung.com>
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
Date: Fri, 11 Dec 2026 21:14:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] lib/lz4: out-of-line bitcount calls in LZ4_NbCommonBytes()
  hot loop
--

commit 5e875a0923dff76cdf96f6b07d8d6153df50aa21
Author: Michal Wilczynski <m.wilczynski@samsung.com>

lib/lz4: switch the compressor to the vendored sources

This commit replaces the forked LZ4 compressor in lib/lz4/lz4_compress.c
with thin wrappers around the vendored upstream/lz4.c, makes LZ4_stream_t
an incomplete type in include/linux/lz4.h, and adds wrkmem alignment checks.

> diff --git a/lib/lz4/lz4_compress.c b/lib/lz4/lz4_compress.c
> index 2a397bb2c661d..941e32a19ac97 100644
> --- a/lib/lz4/lz4_compress.c
> +++ b/lib/lz4/lz4_compress.c
> @@ -1,937 +1,101 @@
[ ... ]
> +#include "lz4_deps.h"
> +#include "upstream/lz4.c"

[Severity: Medium]
Does switching to upstream/lz4.c without defining LZ4_FORCE_SW_BITCOUNT
turn LZ4_NbCommonBytes() into an out-of-line function call on targets
without compile-time hardware bit-scan instructions?

Previously, lib/lz4/lz4defs.h implemented LZ4_NbCommonBytes() using inline
__ffs() or __fls().  On RISC-V with CONFIG_RISCV_ISA_ZBB=3Dy that used an
inline runtime-patched Zbb ctz alternative, and on
CONFIG_CPU_NO_EFFICIENT_FFS targets it stayed inline via generic___ffs().

Without LZ4_FORCE_SW_BITCOUNT in lib/lz4/lz4_deps.h, LZ4_NbCommonBytes()
in upstream/lz4.c uses __builtin_ctz*() / __builtin_clz*().  On RISC-V
(where KBUILD_BASE_ISA omits _zbb) and CONFIG_CPU_NO_EFFICIENT_FFS
targets, these lower to out-of-line __ctz*/__clz* calls in lib/clz_ctz.c.

Since LZ4_compress_generic_validated() -> LZ4_count() calls
LZ4_NbCommonBytes() on every match, this puts a function call and
caller-saved register spills in the innermost compression loop (and a
cross-module call when CONFIG_LZ4_COMPRESS=3Dm).

Defining LZ4_FORCE_SW_BITCOUNT in lib/lz4/lz4_deps.h for these targets
would keep the bit-scan inline via upstream's branchless fallback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lz4-vendor=
-upstream-v4-0-3e06db958eee@samsung.com?part=3D13

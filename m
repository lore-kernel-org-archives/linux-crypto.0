Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023654;
	b=hrIwuPP9gsRfxVssOPIbHD6RBcbkf5ZHUtq8XUcG5zXMC8PhCUUQyxYuofxKJd5l7fgV
	 nfZNgr/fj9mk41gFTaviVcFMW4cFo30ZMrdHaXfEDWnMFzJhx7Yefx9F4iS1E5Z/9GeWy
	 d4wRk6vMAsPMvyxuM9HVqk6hqcqevuF+EypUCTHtyCEihomRADNy0FDSxja65AcC7tL8d
	 k1bFR9iFOZFjtrw5jW/E0s46IF5etK9ZQyDjXilX0bTtbx1axEi1RAm1jnz6rhidHeuf/
	 XIW+0l+GSJg7Fww/751v7ptAWHDQJk+pfUog3UPV31lSkoYl6ju4VoZ/8SMxguwtStQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jOQ+rSyQpvrR6T4dA9MiEU1IL7TfR40En/MB2QNU3/g=;
	b=0eQFUxikhd1lwZfKy5cQbeHmgBTRoGfQ9NGzgzJRoGdQtrNpkX5P3tGYHbZl4e0Ti+mg
	 mvvoUASOYHsdrrgtGDvIOiKNKqLiNilA7D6vWWWFfN+vUbx9byeCy4fd9+ODARMxNilYJ
	 EpLT5s5zi8hQJhddO5s0jd9xlkD8mN/iKgG5uOuDcyJEIDF36zvK3E25WHKXM9chIl0Gq
	 z7gi1k+v4qtIHDn2ltfH3Ox8c3yQqy5TjJ3kZbd8rA/H6IBDB74cmDAY2ZQvH4XuZSwDa
	 6+O2xKq6tLuYroFQZl5xLOnQh2O9d+ddMyNKpqGwNCP+guAA60dvXZbEuM/Eoxomp8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zp5WVNpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A8B8606A325;
	Fri, 11 Dec 2026 21:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zp5WVNpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C3131F01563;
	Fri, 11 Dec 2026 21:14:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023654;
	bh=jOQ+rSyQpvrR6T4dA9MiEU1IL7TfR40En/MB2QNU3/g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zp5WVNpHuzXP466EMd1z69Q1kTerxBtiByd+XSHcHWPkMu0vcVhCqcKUOaZ6pFmS3
	 RxAkSM9IyHJ62ZkjzoRyu0fFQERobc2/8YDK5qREZa9yY8xmHowvI1BBESeD1Wj6jC
	 RwS6tx13sSzKCtbuuhk1MoEyaxlUPfzDXCAqwlzcLKAbzAmwvRqqkR3TwY+QyAaph4
	 qP40CESpNmmbgZU1IpCe3huayZREdHl5UCbDg2bkytYBYZYf81fu4mgHaiMmYZqn5n
	 DiKecZYV9ttjdtR9WYE6pnYo7sCbz88/NJPYRAGpzs2C+S+oAI95w4GxRAYHwxYMjP
	 gdBoHVtEZJ97A==
Message-ID: <sashiko-outbox-264614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 17/18] lib/lz4: add KUnit tests for compression and
 decompression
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
In-Reply-To: <20261210-lz4-vendor-upstream-v4-17-3e06db958eee@samsung.com>
References: <20261210-lz4-vendor-upstream-v4-0-3e06db958eee@samsung.com>
 <CGME20261210210510eucas1p25945e903b1d580c908abc0f28163053b@eucas1p2.samsung.com>
 <20261210-lz4-vendor-upstream-v4-17-3e06db958eee@samsung.com>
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
Date: Fri, 11 Dec 2026 21:14:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] lib/lz4: missing cond_resched() in long KUnit test loops
- [Low] lib/lz4: heavy KUnit cases not marked KUNIT_CASE_SLOW
- [Low] lib/lz4: KUnit decompression tests reuse populated destination
  buffers
- [Low] lib/lz4: KUnit HC dictionary test does not match zram lz4hc path
--

commit 273b70795e3f675527e4d1c4ae634bebbfebf097
Author: S. Biplab Raut <Biplab.Raut@amd.com>

lib/lz4: add KUnit tests for compression and decompression

This commit adds KUnit test suites covering LZ4 decompression, compression,
in-place decompression margins, dictionary paths, and LZ4HC levels.

> diff --git a/lib/lz4/tests/lz4_kunit.c b/lib/lz4/tests/lz4_kunit.c
> new file mode 100644
> index 0000000000000..627c7b33497df
> --- /dev/null
> +++ b/lib/lz4/tests/lz4_kunit.c

[ ... ]

> +		poison(dst, size);
> +		r =3D lz4_dec(c, dst, csize, size);
> +		if (r !=3D size || memcmp(dst, src, size) || !guard_ok(dst, size))
> +			fails++;
> +
> +		poison(dst, size + 37);
> +		r =3D lz4_dec(c, dst, csize, size + 37);
> +		if (r !=3D size || memcmp(dst, src, size) ||
> +		    !guard_ok(dst, size + 37))
> +			fails++;
> +
> +		k =3D 1 + prng(&s) % size;
> +		poison(dst, k);
> +		r =3D lz4_dec_partial(c, dst, csize, k, k);
> +		if (r !=3D k || memcmp(dst, src, k) || !guard_ok(dst, k))
> +			fails++;
> +
> +		poison(dst, size);
> +		r =3D lz4_dec_partial(c, dst, csize, k, size);
> +		if (r < k || r > size || memcmp(dst, src, r) ||
> +		    !guard_ok(dst, size))
> +			fails++;

[Severity: Low]
Could the later decompression checks in lz4_decompress_test_roundtrip()
silently pass if a decoder omits writing output bytes?

The first lz4_dec() writes src into dst, and poison() only fills the guard
bytes past the capacity, so dst already holds the expected plaintext before
the oversized and partial calls run.

The same happens in lz4_compress_test_dict_stream(), where
LZ4_decompress_safe_usingDict() reuses out right after decode_with_dict()
filled it with page.  Clearing the destination buffer before each decode
would avoid false passes.

[ ... ]

> +	for (it =3D 0; it < LZ4_KUNIT_INPLACE_ITERS; it++) {
> +		int size =3D 64 + prng(&s) % (max - 64);
> +		int csize;
> +
> +		gen(src, size, &s, 10 + prng(&s) % 85);
> +		csize =3D lz4_comp(src, comp, size, cbound, wrk);
> +		if (csize <=3D 0 || !decodes_to(comp, csize, src, size, ref))
> +			continue;
> +		if (!inplace_ok(comp, csize, ref, size, buf, bufcap))
> +			fails++;
> +	}

[Severity: Medium]
Can this loop trigger soft lockup or RCU CPU stall warnings on kernels with
CONFIG_PREEMPT_NONE or CONFIG_PREEMPT_VOLUNTARY?

lz4_decompress_test_inplace() runs 30,000 iterations of data generation,
compression, and two decompressions without calling cond_resched(), which
can monopolize a CPU for seconds under KASAN or slower emulation.

The same applies to the long loops in lz4hc_compress_test_levels(),
lz4_decompress_test_inplace_worst_case(), lz4_decompress_test_roundtrip(),
and lz4_decompress_test_malformed().  Calling cond_resched() periodically
in these loops, as lib/tests/memcpy_kunit.c does, would avoid stalls.

[ ... ]

> +/* zram's lz4hc backend: reset once, reload the dict before every page */
> +static void lz4hc_compress_test_dict_stream(struct kunit *test)

[ ... ]

> +	cstrm =3D lz4_kunit_alloc(test, LZ4HC_MEM_COMPRESS);
> +	dstrm =3D lz4_kunit_alloc(test, LZ4_MEM_DECOMPRESS);
> +
> +	gen(dict, LZ4_KUNIT_DICT_SIZE, &s, 50);
> +	LZ4_resetStreamHC(cstrm, 9);
> +
> +	for (it =3D 0; it < LZ4_KUNIT_HC_DICT_ITERS; it++) {
> +		int c, r;
> +
> +		fill_from_dict(page, dict, &s);
> +		if (LZ4_loadDictHC(cstrm, (const char *)dict,
> +				   LZ4_KUNIT_DICT_SIZE) !=3D LZ4_KUNIT_DICT_SIZE) {
> +			fails++;
> +			continue;
> +		}
> +		c =3D LZ4_compress_HC_continue(cstrm, (const char *)page,
> +					     (char *)comp, LZ4_KUNIT_PAGE,
> +					     cbound);
> +		r =3D c > 0 ? decode_with_dict(dstrm, dict, comp, c, out) : -1;

[Severity: Low]
Does lz4hc_compress_test_dict_stream() actually exercise zram's lz4hc
dictionary path?

In drivers/block/zram/backend_lz4hc.c, lz4hc_setup_params() primes one
stream and lz4hc_compress() copies LZ4HC_MEM_COMPRESS bytes from it via
memcpy() before each LZ4_compress_HC_continue() across levels 1..16, while
lz4hc_decompress() calls LZ4_decompress_safe_usingDict().

This test instead reloads the dictionary on every page at level 9 and
decodes via decode_with_dict(), leaving zram's primed-stream memcpy() path
(including optimal-parser levels 10..16) and HC
LZ4_decompress_safe_usingDict() uncovered.

[ ... ]

> +static struct kunit_case lz4_decompress_test_cases[] =3D {
> +	KUNIT_CASE(lz4_decompress_test_roundtrip),
> +	KUNIT_CASE(lz4_decompress_test_malformed),
> +	KUNIT_CASE(lz4_decompress_test_offset0),
> +	KUNIT_CASE(lz4_decompress_test_overlong),
> +	KUNIT_CASE_SLOW(lz4_decompress_test_length_wrap),
> +	KUNIT_CASE(lz4_decompress_test_inplace),
> +	KUNIT_CASE_SLOW(lz4_decompress_test_inplace_worst_case),
> +	{}
> +};

[ ... ]

> +static struct kunit_case lz4_compress_test_cases[] =3D {
> +	KUNIT_CASE(lz4_compress_test_bound),
> +	KUNIT_CASE(lz4_compress_test_limited),
> +	KUNIT_CASE(lz4_compress_test_accel),
> +	KUNIT_CASE(lz4_compress_test_destsize),
> +	KUNIT_CASE(lz4_compress_test_dict_stream),
> +#if IS_REACHABLE(CONFIG_LZ4HC_COMPRESS)
> +	KUNIT_CASE(lz4hc_compress_test_levels),
> +	KUNIT_CASE(lz4hc_compress_test_dict_stream),
> +#endif
> +	{}
> +};

[Severity: Low]
Should lz4_decompress_test_inplace and lz4hc_compress_test_levels be marked
KUNIT_CASE_SLOW?

lz4_decompress_test_inplace() runs 30,000 iterations (over 10x the work of
lz4_decompress_test_inplace_worst_case()) and lz4hc_compress_test_levels()
runs 1,440 HC compressions.  Without KUNIT_CASE_SLOW, KUnit warns once a
case takes 2 seconds or more and speed!=3Dslow runs cannot skip them.

In lz4hc_compress_test_levels(), calling lz4_kunit_alloc() inside the level
loop also retains 12 work buffers (~3.44 MiB) until the test finishes, and
levels 12..16 all clamp to level 12 and repeat 60 full optimal-parser
iterations each.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-lz4-vendor=
-upstream-v4-0-3e06db958eee@samsung.com?part=3D17

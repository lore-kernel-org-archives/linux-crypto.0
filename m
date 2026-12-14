Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220093;
	b=Ek4PD4d6y2oFBmZTs9r59SIcdNgP+xnkHVf56MgCSAi6ZBLBB8nJEVLNP5gs6dIYxzLJ
	 ww+kkzuAb8qyw3e7sOWtoHHzvYoUsHWyu74BLaajQMiUHMRr9oForAWPJc6cz+RkkALRS
	 q8INJFBhxeZKPtudRUcjKkoQeS7SBsHkKXk9yWISygqh911+ZlAaHaHVq8lifDRivZIif
	 sWK0oG90Dn82HzlMh1W0a3hICJI3I+fI9W6dmEXiqvfFrirlYwH76kBlGBlsWE2IMOE3k
	 73d56PgGzUPGig1eGJwUiQvlfCNQTLHLpGhUvXyGMtKBCaNVHWCmR2TptcWthTS4T/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8EDko4EIuzIroqz6riv2vRtis7b2HcRMYjC4JjukuFY=;
	b=MwGDyNl2FDHNdpmxxiTC7PTqsV13kMF4BJWbgluLEBO4R/sw5bpOhorRcaXVxHLsSGH4
	 ZAMifb3fCLFSIWC2slkPuVIKcGyRhMvGXoXPGhW9qqQX+GyLPE3ys7tRmxSow0izB9O/s
	 QXxl/gnjvmExJB9uitYQtgzfwIiR8WO290JRqbud5VLU6UkLhxd6BbdqCaOe7rFATmF6X
	 1ssirFRtyMmT5UDO89hjMzIQqfROHFVNNJR+E6k6zRGksmWP2O/JC+vbs+8optlAxrb8K
	 d0DzEXVfNvdpPE/LdD3bxZI456M6rrlMa1AZ2RHYCGtpL5wm5Ni6G1zAujcYRvfA2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7obMvz9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5747B606A31D
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 03:48:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G7obMvz9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1479E1F00936;
	Mon, 14 Dec 2026 03:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220093;
	bh=8EDko4EIuzIroqz6riv2vRtis7b2HcRMYjC4JjukuFY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=G7obMvz9Ea1kzsqjoMIsV9yTXwu4cXHLvSTGUgZTyBDmqmA/SOY4lLIZ5FObKmhyN
	 lybThu0mGGTFn7A0aEJRXkSKw2kRw48VzpV43DbeHzjp4+yOG/XKmPHH9GjvqwXv8Z
	 V9OuXfIKj/QcZOQ5X6jFz5wnKcSv3Kc+mbXrPmBzeozz6EWwg/Pr4c5jjp9tEznnD2
	 gMJJ7ZseUci0wxeLvRffJ7gkf/0xQyYwUHEm3O1ue+WAQv5p0GjFJFgOVE77TKWg0F
	 dOQurHcEHi24428kmLWQmtsjIETI5pBv3hmvwIM5xJAy7VJok8lkCY+Z3kGVC6H1uB
	 rmFi1sFcJ6o+Q==
Date: Sun, 13 Dec 2026 19:48:11 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org,
	linux-crypto@vger.kernel.org
Subject: Re: [PATCH v2] lib/crc: Improve Barrett reduction for arm and arm64
 CRC-T10DIF
Message-ID: <20261214034811.GB2112@sol>
References: <20261213053924.408770-1-16567adigashreesh@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213053924.408770-1-16567adigashreesh@gmail.com>

On Sun, Dec 13, 2026 at 11:09:23AM +0530, Shreesh Adiga wrote:
> Use 64-bit polynomial structure to implement the Barrett reduction
> sequence with 3 PMULL rather than 4. This is based on x86's
> implementation and is described in the Intel Whitepaper for 64-bit CRC
> reduction.
> 
> The fold constants are kept as 16-bit values, as they are shared with
> the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic,
> x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
> kept as a separate final fold constant instead.

This should say `x^48 * (x^80 mod G(x))`, not `x^128 mod G(x)`.
`x^128 mod G(x)` is already in `.Lfold_across_16_bytes_consts` (0xa010).

> -	// Load G(x) and floor(x^48 / G(x)).
> +	// Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
>  	ld1		{fold_consts.2d}, [fold_consts_ptr]
>  
>  	// Use Barrett reduction to compute the final CRC value.
> -	pmull2		v1.1q, v0.2d, fold_consts.2d	// high 32 bits * floor(x^48 / G(x))
> -	ushr		v1.2d, v1.2d, #32		// /= x^32
> -	pmull		v1.1q, v1.1d, fold_consts.1d	// *= G(x)
> -	ushr		v0.2d, v0.2d, #48
> -	eor		v0.16b, v0.16b, v1.16b		// + low 16 nonzero bits
> -	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0.
> -
> -	umov		w0, v0.h[0]
> +	ext		v1.16b, v0.16b, v0.16b, #8	// high 64-bits to lower lane
> +	pmull		v1.1q, v1.1d, fold_consts.1d	// *= (floor(x^80 / G(x)) - x^64)
> +	eor		v1.16b, v0.16b, v1.16b		// + high 64-bits * x^64
> +	pmull2		v1.1q, v1.2d, fold_consts.2d	// high 64 bits * (G(x) - x^16) * x^48
> +	eor		v0.16b, v0.16b, v1.16b		// + low 64-bits
> +	// Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of v0.d[0].

Unlike x86 pclmulqdq and arm32 vmull.p64, arm64 has no cross-lane pmull,
so shuffling v0 with ext puts an extra instruction on the critical path.

Moving the constant instead (duplicating floor(x^80 / G(x)) - x^64 into
the high lane off the critical path and using pmull2 directly on v0)
avoids that.

For example, with .Lbarrett_reduction_consts placed before the final
fold constant (untested):

        // Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48',
        // and load 'x^48 * (x^80 mod G(x))' into both lanes of v3.
        ld1        {fold_consts.2d}, [fold_consts_ptr], #16
        ld1r        {v3.2d}, [fold_consts_ptr]

        // Fold the high 64 bits into the low 64 bits, while also multiplying by
        // x^64.  This produces a 128-bit value congruent to x^64 * M(x) and
        // whose low 48 bits are 0.
        ext        v0.16b, v2.16b, v7.16b, #8
        pmull2        v7.1q, v7.2d, v3.2d        // high bits * x^48 * (x^80 mod G(x))
        dup        v3.2d, fold_consts.d[0]       // floor(x^80 / G(x)) - x^64 in high lane
        eor        v0.16b, v0.16b, v7.16b        // + low bits * x^64

        // Use Barrett reduction to compute the final CRC value.
        pmull2        v1.1q, v0.2d, v3.2d        // high 64 bits * (floor(x^80 / G(x)) - x^64)
        eor        v1.16b, v0.16b, v1.16b        // + high 64 bits * x^64
        pmull2        v1.1q, v1.2d, fold_consts.2d    // quotient * (G(x) - x^16) * x^48
        eor        v0.16b, v0.16b, v1.16b        // + low 64 bits

That ordering also gets rid of the unused .quad 0 (optional; on arm32
.L16x64perm would then need to move to keep its 16-byte alignment).

> +    eor        v1.16b, v0.16b, v1.16b        // + high 64-bits * x^64
> +    pmull2        v1.1q, v1.2d, fold_consts.2d    // high 64 bits * (G(x) - x^16) * x^48

Nits: "64-bits" => "64 bits", here and in the other comments.  Also,
"high 64 bits" in this last comment refers to the quotient in v1, not v0
as in the preceding lines.  Saying "quotient" would be clearer.  Same
for the arm32 version.

- Eric

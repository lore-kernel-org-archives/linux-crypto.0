Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797109671;
	b=GpbVSmL1GjPkm/b1bntctj6qXqozm2JijxFAV1U013GfgmiCeUJ5O7MUYSwRtUcE1mrP
	 wkBjlCNzMFqztNq3TXvfDc9kHmdlXrTHevuX3b1rNAbQR7t7iPUCea1OoNUOMmYj/4q9d
	 CveKD0/EI1CbCYa/Jc/7TGXurZXXGU2jW+yGNKoipFdzI9jIIrUnp12063jCthZJT120m
	 iTjFyiDiM2gQdPVV5LMehf15ka1bsxCSLcyZlf4aN4drYz3aktARgIwILI/Z8dUMQjgHN
	 BNgbMEfhWQgdbsGhKyqLtvnXFH+0n8R96uqoJhpuFX6PpuoHiy6n5MAbIOFfdgjebgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797109671;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3IGu2hCSmgQXQoRBbqEOCLViUZKcHSp54tNBDlLyofE=;
	b=UMfx0+2z4L6IarJKRLy+65iWMHA1Lc9MyMoWcobboMtDRwEIOQqoYjQomsziG28WwN+s
	 DerqDXIa6wVkidC2r7ogEECEuk73gq554Pqvmr1L0MkWq+/l3Tm3r96UDLxDYn5J1NNOz
	 xYoHp1qWDK5fjwNukIkQIlHCJ3gXE3efp1kGRfz9xA8ppfoaiXedSLmeBgg/5OUMwveLi
	 r2HsMcBYNumHI9XY9Fnu61ikpsZQQtfawBACSOTlCkKbbOODovRGpaHoFpX0d67Cf3VGU
	 jk2/blTQWgABRfYvtos0+dUjwlK0s/24o0eGBMQYKcSxc1DBd9dBOqXhNFwxtDxoGJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvmDG5qg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921CE606A31A
	for <linux-crypto@vger.kernel.org>; Sat, 12 Dec 2026 21:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvmDG5qg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014891F00936;
	Sat, 12 Dec 2026 21:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109671;
	bh=3IGu2hCSmgQXQoRBbqEOCLViUZKcHSp54tNBDlLyofE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UvmDG5qg8taHz9D5z+jfdPecPEdoANhwC00Bwdn/bukKcW/3TizOGZipc25XkUGqQ
	 xr4SPDKgoSijzo8JjN4DkbtMuVLAJxoXSJhngsfyM3xE1RJ/zwTFGdVrQUQtUK7ysf
	 QAGsBR2yVkuD1i5m6NdKm9wWODHA1llwOKEyfhbmFNCl7tyXnSLGUzRRP1Iwk4g0Mq
	 Ff/eqFdxQ43QUtaW6iA3VMvWvOrkzg8gQdngcdrOX7wIufOlTYubJOuVfYNG35VkxX
	 zSDZYi2EnSoTGBzxdxphQFJDObLGvyURWWScd9vF+yPG0bAvEd4J4W/vV0nZ8+rZZb
	 PveerGcw2hpuw==
Date: Sat, 12 Dec 2026 13:07:49 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Shreesh Adiga <16567adigashreesh@gmail.com>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-crypto@vger.kernel.org
Subject: Re: [PATCH] lib/crc: Improve Barrett reduction for arm and arm64
 CRC-T10DIF
Message-ID: <20261212210749.GB8422@quark>
References: <20261212152328.1326895-1-16567adigashreesh@gmail.com>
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
In-Reply-To: <20261212152328.1326895-1-16567adigashreesh@gmail.com>

On Sat, Dec 12, 2026 at 08:53:27PM +0530, Shreesh Adiga wrote:
> Use 64-bit polynomial structure to implement the Barrett reduction
> sequence with 3 PMULL rather than 4. This is based on x86's
> implementation and is described in the Intel Whitepaper for 64-bit CRC
> reduction.
> 
> The fold constants are kept as 16-bit values, as they are shared with
> the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic,
> x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
> kept as a separate final fold constant instead.
> 
> Also change the Byteshift table to be similar to the crc64_nvme one
> and replace EOR with 0x80 by bitwise-not MVN which saves one
> instruction.
> 
> Tested for correctness using KUnit for AArch32 and AArch64 using QEMU
> for both PMULL and fallback cases.
> 
> Signed-off-by: Shreesh Adiga <16567adigashreesh@gmail.com>

Thanks.  The math and instructions look right.  At some point I would
still like to unify the different CRC variants (as x86 has), rather than
optimizing each one separately.  I would also suggest that
linux-arm-kernel@lists.infradead.org be Cc'ed on arm / arm64 assembly
code changes.  Anyway, a few comments below:

It would be helpful to include before/after benchmark numbers.  I would
not consider it mandatory in this case, since the 3-pmull reduction is
known to be better (both from other implementations, and from first
principles).  But it would be nice to include.

"both the p64 and p8 code paths" would be clearer than "PMULL and
fallback cases", since "fallback" could also mean the generic C
fallback.

>  	// Fold the high 64 bits into the low 64 bits, while also multiplying by
> -	// x^64.  This produces a 128-bit value congruent to x^64 * M(x) and
> -	// whose low 48 bits are 0.
> -	vmull.p64	q0, q7h, FOLD_CONST_H	// high bits * x^48 * (x^80 mod G(x))
> +	// x^64.  This produces a 128-bit value congruent to x^64 * M(x).
> +	vmull.p64	q0, q7h, FOLD_CONST_H	// high bits * (x^128 mod G(x))
>  	veor.8		q0h, q0h, q7l		// + low bits * x^64

The low 48 bits are still 0, and that's why the final CRC ends up in
bits 48-63 after the Barrett reduction.  Please keep that part of the
comment (in both files).

>  	// Use Barrett reduction to compute the final CRC value.
> -	vmull.p64	q1, q0h, FOLD_CONST_H	// high 32 bits * floor(x^48 / G(x))
> -	vshr.u64	q1l, q1l, #32		// /= x^32
> -	vmull.p64	q1, q1l, FOLD_CONST_L	// *= G(x)
> -	vshr.u64	q0l, q0l, #48
> -	veor.8		q0l, q0l, q1l		// + low 16 nonzero bits
> -	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of q0.
> -
> -	vmov.u16	r0, q0l[0]
> +	vmull.p64	q1, q0h, FOLD_CONST_L	// high 64 bits * floor(x^128 / G(x)) - x^64
> +	veor.8		q1h, q1h, q0h		// + high 64-bits
> +	vmull.p64	q1, q1h, FOLD_CONST_H	// *= G(x) - x^64
> +	veor.8		q0l, q0l, q1l		// + low 64-bits
> +	// Final CRC value (x^16 * M(x)) mod P(x) is in upper 16 bits of q0l.

A few comment nits here (and in the arm64 version):

- Missing parentheses around 'floor(x^128 / G(x)) - x^64'

- For consistency, avoid the hyphen: "64 bits" instead of "64-bits"

- Saying '*= G(x) - x^64' is a bit imprecise since only the high 64 bits
  of 'q1' are multiplied, not all of 'q1'.

Maybe something like:

	vmull.p64	q1, q0h, FOLD_CONST_L  // high 64 bits * (floor(x^80 / G(x)) - x^64)
	veor.8		q1h, q1h, q0h          // + high 64 bits * x^64
	vmull.p64	q1, q1h, FOLD_CONST_H  // high 64 bits * (G(x) - x^16) * x^48
	veor.8		q0l, q0l, q1l          // + low 64 bits

>  // Fold constants precomputed from the polynomial 0x18bb7
> -// G(x) = x^16 + x^15 + x^11 + x^9 + x^8 + x^7 + x^5 + x^4 + x^2 + x^1 + x^0
> +// P(x) = x^16 + x^15 + x^11 + x^9 + x^8 + x^7 + x^5 + x^4 + x^2 + x^1 + x^0
> +// G(x) = x^48 * P(x), used for the final reduction

I'd prefer not renaming G(x) to P(x), as it adds churn to all the fold
constant comments and diverges from the x86 code.

The new constants can be expressed in terms of the 16-bit G(x) just like
crc-pclmul-consts.h does: `x^48 * (x^80 mod G(x))` (unchanged from
before), `floor(x^80 / G(x)) - x^64`, and `(G(x) - x^16) * x^48`.

>  // For 1 <= len <= 15, the 16-byte vector beginning at &byteshift_table[16 -
> -// len] is the index vector to shift left by 'len' bytes, and is also {0x80,
> -// ..., 0x80} XOR the index vector to shift right by '16 - len' bytes.
> +// len] is the index vector to shift left by 'len' bytes, and is also {0xff,
> +// ..., 0xff} XOR the index vector to shift right by '16 - len' bytes.

"and its bitwise NOT is the index vector to shift right by '16 - len'
bytes." reads a bit more clearly now that it uses vmvn/mvn.

>  .Lbyteshift_table:
> -	.byte		 0x0, 0x81, 0x82, 0x83, 0x84, 0x85, 0x86, 0x87
> -	.byte		0x88, 0x89, 0x8a, 0x8b, 0x8c, 0x8d, 0x8e, 0x8f
> +	.byte		0xff, 0xfe, 0xfd, 0xfc, 0xfb, 0xfa, 0xf9, 0xf8
> +	.byte		0xf7, 0xf6, 0xf5, 0xf4, 0xf3, 0xf2, 0xf1, 0xf0
>  	.byte		 0x0,  0x1,  0x2,  0x3,  0x4,  0x5,  0x6,  0x7
> -	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0x0
> +	.byte		 0x8,  0x9,  0xa,  0xb,  0xc,  0xd,  0xe , 0xf

Might as well fix the stray space before the comma between 0xe and 0xf
while touching this line (in both files).

> diff --git a/lib/crc/arm64/crc-t10dif-core.S b/lib/crc/arm64/crc-t10dif-core.S
> index 71388466825b..e24d3566491f 100644
> --- a/lib/crc/arm64/crc-t10dif-core.S
> +++ b/lib/crc/arm64/crc-t10dif-core.S
> @@ -320,8 +320,7 @@ SYM_FUNC_END(__pmull_p8_16x64)
>  	tbl		v1.16b, {v7.16b}, v2.16b
>  
>  	// v3 = first chunk: v7 right-shifted by '16-len' bytes.
> -	movi		v3.16b, #0x80
> -	eor		v2.16b, v2.16b, v3.16b
> +	mvn		v2.16b, v2.16b	// v2 = v2 ^ [0xff, 0xff, ... 0xff]
>  	tbl		v3.16b, {v7.16b}, v2.16b

This inline comment can be dropped to match the arm version, since `mvn`
is self-explanatory.

>  	// Use Barrett reduction to compute the final CRC value.
> -	pmull2		v1.1q, v0.2d, fold_consts.2d	// high 32 bits * floor(x^48 / G(x))
> -	ushr		v1.2d, v1.2d, #32		// /= x^32
> -	pmull		v1.1q, v1.1d, fold_consts.1d	// *= G(x)
> -	ushr		v0.2d, v0.2d, #48
> -	eor		v0.16b, v0.16b, v1.16b		// + low 16 nonzero bits
> -	// Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0.
> -
> -	umov		w0, v0.h[0]
> +	ext		v1.16b, v0.16b, v0.16b, #8      // high 64-bits to lower lane

Spaces instead of a tab before the comment here.

> +	pmull		v1.1q, v1.1d, fold_consts.1d	// *= floor(x^128 / G(x)) - x^64
> +	eor		v1.16b, v0.16b, v1.16b		// + high 64-bits
> +	pmull2		v1.1q, v1.2d, fold_consts.2d	// *= G(x) - x^64
> +	eor		v0.16b, v0.16b, v1.16b		// + low 64-bits
> +	// Final CRC value (x^16 * M(x)) mod P(x) is in upper 16 bits of v0.1d.

Nit: `v0.d[0]` is clearer than `v0.1d` in prose (matching `v0.h[3]` below).

- Eric

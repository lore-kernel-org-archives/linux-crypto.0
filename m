Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267926;
	b=H+Abypy0YCrUMwR7Daiano2aUMH0qW8IP23mBXOAs4JactEL495koV5YnkwU9hFShDsv
	 zKkwkRc9Ub2MrlTsEsBj/fwXSppu229s8Af16RwlaXjjbOJlJESe0JWuYbszWM2jWCgDZ
	 D0Le9b+F+K4L39kvP4injsbE8YS6JmiRe1oWxuYbhhXWcsAKEycsv2L9xAljqvpAh7oZ6
	 XUb+SgXTCXhdrjF2aU1cdK63IEGnKwQrdV5z+Qus+G10ZgG+/wPTAMnrk/sqB4zVVwyv5
	 sH7IlH/2ZbmKKFrzmLS/Wd1Bw94tR7KApH8KSlPNrMsrIi4YALQAbdUNLRsCp9M6G0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=;
	b=M/Y5qHk86uzCBgEaxYSqSNagrSUKhcrxCmRGsR+i1HjZW4Ka15McyQTUUPcFI+z7GpKl
	 ATyZGbpT8azH/Lf+KhZWTNghrod9ZXyeKw0dLrvMc9SH6hMGhkERKub67ggcgofNsKChW
	 BxZaIFP6h4UMPeIdc0FZ1DxWyhTt40p9laGl9UgWzzbgXErUGqGKx+GCp/cYCrEApFicY
	 4o2LvkkSid2vsp8EWkRiM6wA9PZAJdj3RzorkM2A6Vb0ynWGhgwyru/Tmz4PjRNGNgMWD
	 bDFoO8dkUjLCvAvF0wv/qMgMjVf7PnOPNpF4429pDdnFXpQ7Avav+ADUUjvDcFJBWRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+V+dFSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96D09606A31D
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 17:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96D09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+V+dFSN
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4815751a12.2
        for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 09:05:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797267924; cv=none;
        d=google.com; s=arc-20260327;
        b=PeaNT6ZMFZDlhpkFfSAey2ngtWxnx2i7wvwX4xXtfOOG5rXyHorhmryzjY8TXs7+4X
         FNYiJFyIOpC3OYTNZUhZxkE6DeN+kFWSpexxcQYvWDkn3E7EYwxMKfibjzpJjvKAPzdA
         cc4KApsb5n13g6NrSqP/auchbzD4AGvIm6WWM1vpjIXxdna3R8Qs3Kc67OU9Nyq8IHiW
         lvIsvqTiwGag6SL4VkiQnylsLdD0HluW19+8EDE+sxv+11tiv9HAucgoDUPG2IPlD3bY
         TYgJdTMM5r41aGKsF5NO0PROBa3uh4sG0sCl0u6XIKZFVtWkinqi6YImqXCzyOxe/Cr4
         Wtxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=;
        fh=iGkWipeX5buG1XOVrTwJHqT0irpcJAtunb5M5ZJ95No=;
        b=X+dMa90Wca71FStOvJpSbS8bWmc9SbCBYGOeG2iNW2l5RVbPiTwMKWDW1nR+qBzFBi
         EkAz8bL/l6rIo9/L737QTB8Yg8uXhrGJWPa8qd/a3qkBSPPvca+3F3cPCqhCLDoeJUEs
         gnsf4KavasGSSNkhhIQj9FCslAOvcEnd0mpAlSxZ8dhBo6pW0sq/k1jbTAEEo8658GHF
         p48Iwpo1jCbo+tBsOOdvD5ZPuv0IanPsAW5Q3VuPwjXknqU9SGM7gF2sIhf8HaoJTWeN
         ddOomjooUlQ6jmQmu0vjX4IVC/613vPPjfnK4fG1lYknPtup+KVVto9nWzf2sxDLX38U
         /f0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267924; x=1797872724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=;
        b=C+V+dFSNLYjJnsQrGfnJhOkdIV3RdMOWt+NxJ+yE0pyodd8yaeDxA1C18mFf2oolas
         pUKdsnZy7sZumI2uO8IGub0DKCOS2MQhCW5B4W4igA4X+aXgwar/VCw+WG6lAZnbXZw0
         +5r0x9T3PBcedMRrPM99wKGIiIzs5CCgqD7Xk8vhqCL+IEedUbmspiXw/8tELn594Co9
         R9AbEUKWA+Yw+LMdfvkXyOr1ELy2gh5peVNtFpd4A9OQqm72lFtNWDzdKuHq45WCZA8h
         72UQm7XaD20TBYRTiOGMx4q0bW4nainSuNGBKhlvvurx1/J6N5FlEd1dgFdmZbinIKuJ
         BKIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267924; x=1797872724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aXLrV2k2HyJC18YgUyumfagSIL0AyGN8/K1TKJNjX5Q=;
        b=bbkGRIbHunWBk9ByONG3O8lXdUht03GslItT0EZC6wpc804fZpmY1zUVnN0FOXWsnW
         wLVOBgAqLhmdi7c7bJmSuzF+cnh9XIhFlThBDklmvLxSjpPtYpYxJSbPuyYTQDhFvFII
         RDT/v+8tGN3esnNkcU0/rOYF4Ti8tW+AACRvOLoMjOWH3jIT9BWyP90FPpjnjyqYXF+D
         1wPGS2teyLQHfV/6Cyk6G5CjIRengKejSJFkMRPJrQJXcUY3Ynhs+L0rcxMG3mzdBLAS
         kISEPocXzVooFD9e7acyFebPz7zQWfZIxkeB/KApEcAI9A6T50q1jpi+lnrxDMN5vcn3
         vfmQ==
X-Forwarded-Encrypted: i=1; AL+hErHJSeCIXBEyM4QzziEn1j3EgLrxWR912h58S8adnrn2UENMY77jl2bHxXpG/aqVJ6oNiR7dlcXWSo2OodE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSd4gBtAB6l9Cu1F2MhPP6qKiRF+rpBFZES/r378InSACsl+yU
	5qDRo7V6uJSkOsxTSBpk+RRJsRHs7TisHsc4HhCwL9th5ssOuKqeCZhmp17l+NYlV/TF3l3I/i9
	MQIcPxNOIAUgDvDFlyeY6xsFt3hiwr9w=
X-Gm-Gg: AZFdTZftiggfMjJ8nziA4pTw0pkwQ7Abo7Ds2N/6jyfJ0vNMKiA40YySVUQxC/rSSt9
	fK9Iu7vEgDPxeW9NGCDrkUmNbk+WnkmmUq3hNpUmE3OWF3Nt6k5Oyl5HfyXAsPgHvNitUqDbiWa
	Xk78vfiT4t5JkVkiJ+IQLovSsMgKjzxB76pjCqKKhYEmzBx85LHBa5+r7qGSZbC+BLQibpwFLYY
	y6f25L/3MLpJ8iWqpRb3VJVxpHqoIaSNHg1jiw075PheQgDNtXfNPuSf1LP665YeIvjth0dch2h
	WqioQfeWSPEHKBIZoxMjXH7ZyWnWgMDkDT6UMptH98KIS7IanyXhWHDhUKYajiDpZlHB1MOhlCS
	6ei/VfDdfAszjv0yYFlOBnBgiJqGyFDnXxfk5SU+0iig4SneTMdHqo2dwfjU=
X-Received: by 2002:a05:6402:ce49:20b0:6c4:3497:40d5 with SMTP id
 4fb4d7f45d1cf-6c434a68495mr2496489a12.20.1797267923800; Mon, 14 Dec 2026
 09:05:23 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213053924.408770-1-16567adigashreesh@gmail.com> <20261214034811.GB2112@sol>
In-Reply-To: <20261214034811.GB2112@sol>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Mon, 14 Dec 2026 22:35:12 +0530
X-Gm-Features: Aa3M54oR8Inmt_nlzfPALtG-k50XPgaEJ5I8hM2cd_CUA_u-PGupcFyD7Kk7pcI
Message-ID: <CA+-x59Y8+oOsY-ebpxJ=1iYt6jtGK84yq7_aomgN=fakTAoyAQ@mail.gmail.com>
Subject: Re: [PATCH v2] lib/crc: Improve Barrett reduction for arm and arm64 CRC-T10DIF
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

On Mon, Dec 14, 2026 at 9:18=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Dec 13, 2026 at 11:09:23AM +0530, Shreesh Adiga wrote:
> > Use 64-bit polynomial structure to implement the Barrett reduction
> > sequence with 3 PMULL rather than 4. This is based on x86's
> > implementation and is described in the Intel Whitepaper for 64-bit CRC
> > reduction.
> >
> > The fold constants are kept as 16-bit values, as they are shared with
> > the non-PMULL (p8) code path. So unlike x86 crc-pclmul-template.S logic=
,
> > x^128 mod G(x) can't be taken from the 16-byte fold constants, and is
> > kept as a separate final fold constant instead.
>
> This should say `x^48 * (x^80 mod G(x))`, not `x^128 mod G(x)`.
> `x^128 mod G(x)` is already in `.Lfold_across_16_bytes_consts` (0xa010).
>
> > -     // Load G(x) and floor(x^48 / G(x)).
> > +     // Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48'.
> >       ld1             {fold_consts.2d}, [fold_consts_ptr]
> >
> >       // Use Barrett reduction to compute the final CRC value.
> > -     pmull2          v1.1q, v0.2d, fold_consts.2d    // high 32 bits *=
 floor(x^48 / G(x))
> > -     ushr            v1.2d, v1.2d, #32               // /=3D x^32
> > -     pmull           v1.1q, v1.1d, fold_consts.1d    // *=3D G(x)
> > -     ushr            v0.2d, v0.2d, #48
> > -     eor             v0.16b, v0.16b, v1.16b          // + low 16 nonze=
ro bits
> > -     // Final CRC value (x^16 * M(x)) mod G(x) is in low 16 bits of v0=
.
> > -
> > -     umov            w0, v0.h[0]
> > +     ext             v1.16b, v0.16b, v0.16b, #8      // high 64-bits t=
o lower lane
> > +     pmull           v1.1q, v1.1d, fold_consts.1d    // *=3D (floor(x^=
80 / G(x)) - x^64)
> > +     eor             v1.16b, v0.16b, v1.16b          // + high 64-bits=
 * x^64
> > +     pmull2          v1.1q, v1.2d, fold_consts.2d    // high 64 bits *=
 (G(x) - x^16) * x^48
> > +     eor             v0.16b, v0.16b, v1.16b          // + low 64-bits
> > +     // Final CRC value (x^16 * M(x)) mod G(x) is in upper 16 bits of =
v0.d[0].
>
> Unlike x86 pclmulqdq and arm32 vmull.p64, arm64 has no cross-lane pmull,
> so shuffling v0 with ext puts an extra instruction on the critical path.
>
> Moving the constant instead (duplicating floor(x^80 / G(x)) - x^64 into
> the high lane off the critical path and using pmull2 directly on v0)
> avoids that.
>
> For example, with .Lbarrett_reduction_consts placed before the final
> fold constant (untested):
>
>         // Load '(floor(x^80 / G(x)) - x^64)' and '(G(x) - x^16) * x^48',
>         // and load 'x^48 * (x^80 mod G(x))' into both lanes of v3.
>         ld1        {fold_consts.2d}, [fold_consts_ptr], #16
>         ld1r        {v3.2d}, [fold_consts_ptr]
>
>         // Fold the high 64 bits into the low 64 bits, while also multipl=
ying by
>         // x^64.  This produces a 128-bit value congruent to x^64 * M(x) =
and
>         // whose low 48 bits are 0.
>         ext        v0.16b, v2.16b, v7.16b, #8
>         pmull2        v7.1q, v7.2d, v3.2d        // high bits * x^48 * (x=
^80 mod G(x))
>         dup        v3.2d, fold_consts.d[0]       // floor(x^80 / G(x)) - =
x^64 in high lane
>         eor        v0.16b, v0.16b, v7.16b        // + low bits * x^64
>
>         // Use Barrett reduction to compute the final CRC value.
>         pmull2        v1.1q, v0.2d, v3.2d        // high 64 bits * (floor=
(x^80 / G(x)) - x^64)
>         eor        v1.16b, v0.16b, v1.16b        // + high 64 bits * x^64
>         pmull2        v1.1q, v1.2d, fold_consts.2d    // quotient * (G(x)=
 - x^16) * x^48
>         eor        v0.16b, v0.16b, v1.16b        // + low 64 bits
>
> That ordering also gets rid of the unused .quad 0 (optional; on arm32
> .L16x64perm would then need to move to keep its 16-byte alignment).
>
> > +    eor        v1.16b, v0.16b, v1.16b        // + high 64-bits * x^64
> > +    pmull2        v1.1q, v1.2d, fold_consts.2d    // high 64 bits * (G=
(x) - x^16) * x^48
>
> Nits: "64-bits" =3D> "64 bits", here and in the other comments.  Also,
> "high 64 bits" in this last comment refers to the quotient in v1, not v0
> as in the preceding lines.  Saying "quotient" would be clearer.  Same
> for the arm32 version.

Have incorporated the changes in the v3 follow-up. Instead of ld1 +
ld1r and moving the constants memory layout, I've retained layout and
used ldp which should save one instruction. I've left the arm32
version as is though. In case if I should use the ld1 + ld1r instead
of ldp then do let me know.

Thanks,
Shreesh

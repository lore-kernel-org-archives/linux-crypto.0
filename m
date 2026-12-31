Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798739189;
	b=aV7sjjXd9WOF7J3pJq91UzSdTI4JLHruq0B4e3NZeXanLiaF5fEEYfhkUtdEDGIrEOAC
	 vW75c7NbRLgVURyqoiyEFz6j9nZk+XRMUOb+SUTl8uglcuTIuQ4srruALrFht2ySwlo04
	 vnDfm6S1J+pb297YBts1yC4XNW+aQbEcZzrlrWVOGeKMZq9FZyPVYdxRVTVUA0KnyXqR0
	 znhORJF86iEeIyklfr4+mvkrOTlcfHnwIlARWo+e8tMuKO5NAeMxnatFqsxS7TUPfCunl
	 cOyO5F1F8zgNrbNlZCN+7lMw8QvaANAFzB1bv05XX0ogyEfY/tzz/gTBsk1Qe1ttTNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=;
	b=B21tGQm2DL1s1zWwEbfW+mX52n0i9jG1AazeGhaRhWa3zyCiIOnTf5B02NqxvBoW/Y00
	 MoB53JCT+qoIp033SpevliGmXioXI33pO12z2egFSoxl0ey8PlM4L0jRLTKKpw0aPDaB+
	 7j9E239So/AOIdtWnHRaTB2E8EOyW4l6Dcb1Y2HCTbiSXNByWmr+feQgLPIbibqW9D33l
	 9arn/ULgEMEeu8oJ15VUOtzyZGmY3b2LrWrcAejn3n6nWvKwVx0vTYN3gSOjMQfz99Npu
	 McmszokG+6lNPVHPpZiYlv2xvi2rISImySzfdO/rZlE6oQTRmdhov25of8XMZDHVyQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLggkm4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F174606A31F
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 17:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F174606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLggkm4n
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5a89895a1dso329876066b.2
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 09:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739187; cv=none;
        d=google.com; s=arc-20260327;
        b=NV6tenEvp3bWkXQJpzBPCP9CubSnqdlBxX62/KI5w82xlqdwmk3pQZixtEOYNZsM3E
         4JMHdJsAD+2z31PAiQrRHHY1rNXq0IIXtwr1IjM6MmEo0arwugZaMdbDcftTdwvLtrU3
         6UQxP7d7kWuLSJ3GwUkkfvBZe320CbsQhOXWIP6G9pDzM+tZkaWG6XsVNoGA87yUKxqs
         RIcG1DIr5ZHrAZpMl+QjCl07cU31T2RozfhFgcfR6FakFwkVVxdlqfHG7jUxC04MUIYy
         +3QOI8FboDXc8kn4+VZpaw5tNYOh17jbF+ZF7Sx9Vkulale8btr//E21PdKQgtxpychP
         O8nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=;
        fh=+1Keh6UmFtrUAlKnFhdwmpdDX8uU0D8x3zMKXThtzmQ=;
        b=bhTA3xs7+lduI++JGsnkLus0B+yp9svrwHbiEAjR8j5P37XVFcYieBvmImr3WhmWRF
         mkrZGNu/uJtfD20yuTLw6GuST7Kz4dNHwoH4OFnnJ5qfj6HqyqVHi4EL7bFml3gnnJ11
         Wfu6wnU5+jOqRKS8o1hKknQgnus+vYZKb/PZcYjlAahkod/Fs/3SmXtBcqd6P0RcsT/C
         93BMtmmT4m+6yLplMFoZklxyZNnD20Z1V49Owg8oLxbPhLnYfG5PwL4MhOQC9d5zz6zl
         jYzz9RVxmYP90CgR2As52OCadJcCodB5rTic3qVLf5Wz/HIqhjYOUjdjGTugvqZmb7SF
         Ux1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739187; x=1799343987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=;
        b=bLggkm4nbrCI1yKtrkSVDRynjlSYczkPIyBWXTQAfyh3E2OlP94GpxCbsgC56n7RPp
         b1BDbmkTfOA0EmYPzvMezrIfQtPMUOQmP0NG3bjiwwOOk8j4L3VpcdbfRAD6AbFMLkaB
         fH7BC1Q1fLzvc4VPNuG+F6xi04x6qJ0w+6UmHOPJaoIoIZigdfvIzBVpwub3vUz2oKeS
         g6Jdc+kK6Sx01XsiDJfDLRvEQEJ37I8P00cyYE4iXHVr0fXINxXGPx5dRYMSdjiJA1C1
         szJQp/Ij7gsjn61SszgNdC7NYZ1xhz4WPOZXxM24k/EHuocy4JdlMRt7rMU4gfbxGkSP
         Cq+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739187; x=1799343987;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B1gjGGum6Y0KJ6SdceCSUPUMbdSejv9LKsRo4KiMe+I=;
        b=ULhCkT5RiexUSvbyZyGu0Q25hc8+fHDp5lxbKiKUdV6BVCaxyXqox4w8YF2qK8GHOh
         w55G7Hdt0Cmv8bKJrHk++r2ZYatamOf0cFGHXedrs8mfYnqr6CIgPN5isF73rXAsKv3K
         u3GjGAYroWALgxViqxX3fqTP5swynNLbmg+gDih5eDybvuRskzTfpFqg6uviZuqtZwUe
         +5S/7GWdSjG1DIOeTAS3EHvoaPHoWleL8yxX83FVt4DXYG/lyg4D/BxsJcsPvoXlRFg5
         celcqySaLxQ7BC1fu4uVi51dXLfgK+HLf/GfMy4VmX+AFzy4QP9Se+wyVa+DAqzVF+Al
         A2Yw==
X-Forwarded-Encrypted: i=1; AL+hErFj63AEKTKDI20I7JGlCDkJqUVY78TBHaqo71Iqe2RQayUuddAmNsD7FiogFe0DXI6PZiUX/x0PqqpXAFY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVJy+7EuUTwxixIM5pq1UQtrGsuMwrXcJ5e9/vUfIXsklOSX97
	pIkmAd7ikWxr3SPHywDCYW3HFdHdwdDobCoERZ3eO0dwZ3ZKA1rOMe+q1lQqARjVLRnBNm61NMP
	o6N/TyeauOBtQ/1Q80aAjUz1eXN/HJ+N+Uw==
X-Gm-Gg: AZFdTZfdaC8KOXuCq3bE3rTPO+NfNk+WLN5+gdudLlE8no4Lq2I0vg47tpPLONdMsFo
	WIrStf1HBe7iWBydVd65fp2rVlfTEEaogJMYVNuml4ps8hW4UMcmaJrZFeUlgRSIabbIB+zcJdQ
	JLLhsrfflrzhhxKn+SfZvkKP9qDEwy3r4+y8nXb/IBnRTc+UqKHDcNYhdxO6sFBzvNDXbREUdsw
	T/Xh+Vnlf6kTjLKsS6XtwoxuaJFgrLJuftFJWthg1JDys6av/FjQ8IE0oOCYsfeupPcorzUEvXj
	3b65+ZUK04Q2xGcAYDbzqbQueeqr/6S9cU/+3Og20kKih6nig3bJCqR1qgj/dLyeW1KvXtFIE3C
	CrLPveFuhdvSEymS+8alw6CAJF0xboZ5hRLyzzkAKduk4KORKBfDeXaULdKQ=
X-Received: by 2002:a17:906:c141:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c59ea5fd546mr1787318266b.5.1798739186830; Thu, 31 Dec 2026
 09:46:26 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220133943.1347593-1-16567adigashreesh@gmail.com>
 <20261223203401.GG6642@quark> <CA+-x59ZhefHq_B7fZzfN0=MNJzUmRcKC9ta7ZPp4LCmSBbUNjg@mail.gmail.com>
 <20261230184154.GA2498@sol>
In-Reply-To: <20261230184154.GA2498@sol>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Thu, 31 Dec 2026 23:16:13 +0530
X-Gm-Features: Aa3M54rpgL1M3z__RoxN0A6gwzvco5g0YdMKi-qlY4hpl9k_JaWCt3QGYZiMphM
Message-ID: <CA+-x59bxqq_USBxXzuzK+yWQuT98Q78k0HixdB=ar73ybB0iqA@mail.gmail.com>
Subject: Re: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 12:11=E2=80=AFAM Eric Biggers <ebiggers@kernel.org>=
 wrote:
>
> On Thu, Dec 24, 2026 at 11:40:49AM +0530, Shreesh Adiga wrote:
> > Hi Eric,
> >
> > On Thu, Dec 24, 2026 at 2:04=E2=80=AFAM Eric Biggers <ebiggers@kernel.o=
rg> wrote:
> > >
> > > On Sun, Dec 20, 2026 at 07:09:42PM +0530, Shreesh Adiga wrote:
> > > > Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and u=
se
> > > > tbl with bswap_mask like x86 does with pshufb for reversing the byt=
es
> > > > of a vector to perform equivalent of rev64+ext.
> > > >
> > > > This improves performance for 4kB input size and observed around 15=
-20%
> > > > speedup on Cortex-X925, X4, A720 cores using userspace benchmark
> > > > for the same logic.
> > >
> > > Could you clarify whether these results are for the p64 path, the p8
> > > path, or both?  It would also be helpful to test smaller input sizes
> > > such as 16, 64, 255, and 512 bytes, since this adds prologue overhead=
 on
> > > every call.  If you can run a kernel on that hardware,
> > > CONFIG_CRC_BENCHMARK in crc_kunit benchmarks a full range of sizes.
> > The speedup seems to hold for p64, for p8 it is lesser (around 5%).
> > The 16 byte case seems to be slightly slower given it only uses tbl
> > once, 64 bytes and above seems to be better with tbl.
> > Given that it is based on a C implementation which doesn't map to same
> > asm, it might not be exactly accurate.
> > I only have an Android device without root access, so can't run custom
> > kernel to try the crc_kunit accurately :(
> >
> > > > +     // bswap_mask =3D {0xf, 0xe, ..., 0x0}, the tbl indices for r=
eversing
> > > > +     // the bytes of a vector. The first 16 bytes of .Lbyteshift_t=
able are
> > > > +     // {0xff, 0xfe, ..., 0xf0}, so load from that and clear high =
nibble.
> > > > +     adr_l           byteshift_ptr, .Lbyteshift_table
> > > > +     movi            v8.16b, #0xf
> > > > +     ld1             {bswap_mask.16b}, [byteshift_ptr]
> > > > +     and             bswap_mask.16b, bswap_mask.16b, v8.16b
> > >
> > > Since crc_t10dif_pmull is expanded twice, movi + and adds 16 bytes of
> > > .text to save 16 bytes of .rodata, while adding extra instructions an=
d
> > > latency to every call.  Did you consider storing a dedicated 16-byte
> > > .Lbswap_mask constant instead, or did reusing .Lbyteshift_table measu=
re
> > > better due to cache footprint?
> > I observed that we have 96 bytes of fold constants and 32 bytes of the
> > byteshift_table. So I thought we could reuse it instead of adding
> > another table which is only used once. I didn't really observe any
> > measurable difference in both approaches given that it is done only
> > once at startup and amounts to a couple of clock cycles only, even for
> > small 16b cases.
> >
> > At this point I think for reducing latency we can use another
> > dedicated 16b .Lbswap_mask storage and avoid movi + and. Kindly let me
> > know your thoughts on whether that is sufficient or if we should move
> > loading bswap_mask inside the 128b loop only.
>
> I think the dedicated .Lbswap_mask would be better, as long as it's
> placed before .Lbyteshift_table.
Thanks for your inputs! I have submitted v2 follow-up for this based
on this suggestion.

Thanks,
Shreesh

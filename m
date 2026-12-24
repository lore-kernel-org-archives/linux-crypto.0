Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798092663;
	b=KCer/DTZIYq756XEAqE1k7HMq7GvaKGUA/zVCzueOSCEfaw/FYp8mtpGVQKjktv4CuHL
	 93Ai+hgX9XOtcrjn0b/UNLVK8Q+OTjt1hWnTtlGYNDZ32jd6ReeD+PNZox01DQSkkJtjc
	 WAIkt/OyuCLaIEMJVrHEC/wkDRdG44VmU8/tGIJ+R9gmPP/MgZ0HXwdWDagIvo1ZA8Kb3
	 6PpXe/AA2nZAE6OqlRMwV3Xz1yE90PocWei5WEUoeo57zrEMfuubXHSKTB8zFDJ8bKptB
	 /RVDtsraIvioaPj/bL95NOeI26Sq+SsY6CJdPwJJZrIA13LamPu6A59Gtj4848U27Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=;
	b=BYXH9Ky693igGUgl5V+3MzAQC4xdNUVeEjoDboE/t4IOomZp3uszu2vVSYJ7Ifdfi68A
	 5o/8/mAjQ8NQq0BZH+FthQDtXodi/JBYgKZVRuUGtMrBtZUhvC2yYI/U1RI+ij4kTRrme
	 aZOkur4S/YZPZ5mjDUqzSROZpeoAMDm0END6HhdbHXY2zF/4Oroe3uoNCvjqLQlXjvwqu
	 rlIZzA/oHe31KfQhkJf+KlQXrTxTvncVAVUOww3X5I6bFFYwzhLf8yfLbnEwbuc8tP+yA
	 95jR8eZ1U1kHmkXfNilpaNHHFA1AUV82j/ydF8aQa74YWpBcedekHeLuf1KuaGKJZ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvVbv8J9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB1F606A31A
	for <linux-crypto@vger.kernel.org>; Thu, 24 Dec 2026 06:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvVbv8J9
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5678b92ac1so356514566b.0
        for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 22:11:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798092661; cv=none;
        d=google.com; s=arc-20260327;
        b=M4ZU4fjn20tfaZNa50w/6ev0EaPR0Qjo0pTiOtmsfkvTL7SGteciXXR93xGBC8W2a4
         JkGsqvVf8rtFFhQHE/gM07el6rCOyxwZbjvzD+VWVPYoQC0KEk1V0JAXxaT6NZ+xr5eC
         uvvGiDjyk8CuEQ2tI5/zsbtfgnqsnx0B9uMHtGJNEy4KiG4DiKKrcRpoXoQ1awISmZFr
         QuSq5HqBtZWuVPabanEdIjKJrdSdPnjhsUe5jmbA00054e4XHOg9/XGsOjaQQR3HIofn
         o1nB9K5ki1pY61RTu/P7pTyNYBRyqgd96xY/eMECCWRml+0giGp29MqOfyFzQjKBo+FA
         +ncw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=;
        fh=04H4FoBGQgDDoNBgvCoQ++yrdLnoqee543AfP5PyI50=;
        b=WM7lEkQ92GQt9bWVo3aUij7173rkyn59NaA6iPOEycZ53BuAVhgBH5i5PifU7VvR0m
         N8PFgimi6Ev1PtZwtIZihS8jxpNn2v4qES7Y2mGvrn12icUlCiaKJhdsqvnuT7cVOyi9
         gaZjpEfpLkRZPm//F8c4rlnHmbiWpp+/heSQ9wG5ft/WcZjIaFFPO+1/RPIlVfyBwjFq
         LXrBNF6mc9cdgoyObIxBTzK5ynbGAvLgfNOqCrr1bGjCfQxFwM6unIJPbEhgwYaCi8+W
         jAJDf++5Xdf7FNwm55vHgb5BKUzYGaMUI+QtlsYNUrpfkJwhf2O5Iupu5dVqBkHgHOCP
         Q2xg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798092661; x=1798697461; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=;
        b=yvVbv8J9xbNc8Za3vogl+fZZdjdZCJgyq8pxwm3rEx+kr5NthN5HqQny+sd8BlRz72
         +qo9S+qEyOBANe9cQ6+3g+vHkTfHRxW4oCgxaWSzMS0toVv8aBMoHKAJ6GobuHln0gSg
         AmDE0SdzLuJAaG6CQMUtLt477ncYC+53Rx6+agKmDUg6VP5oe8+tZlPTKa7IHUZRvn3d
         /mDEtwDPu3y1QEpgohBJSEV7v/smkWcobbF73z6IDteOuPN6+8Tutb7uVEVodfAM61rp
         7w0BxSf3mzLJWM6KF4LENXD4TSiCWRPf5mhdElDqH7YHclL3s4aK6hQ3h3qNg19H742L
         1Lcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092661; x=1798697461;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XFO7LvSwUyzWeRynBSrWOfzUbBGaDBG9yxNW1VZhGzk=;
        b=TGEu5NkWvJAssAKY9xstBTEAKRihEhn5Keb5ZsBJCaV3d/LPV3TstqfB9jibrrfKdR
         GZOx2h0P0Z8ML55x7KP6dV3o5PuCpiswCUmFaqm59ofXlCCtqSpznEyS9mDAT5ETc/oF
         luJldAEIeVHX7xi0cwYXGhuXQIyLy/LguM1t8U+dcSnrwNRdSyLTpjEhtmxb5TUhkKLf
         e6U5mIc4n8YsHnGvJs3LVtRAThidxQFY8ugpKPfV492rLTDT4tOjOGyMoK5M3adbhstJ
         500uXsDNK8XV6Gna8z38Br5vxdYgebk0fAKz3M33RIUOTxLYlOizUDl/FnDDwLgC+maW
         CCLw==
X-Forwarded-Encrypted: i=1; AL+hErF1rmSgfNSalQyho8ilygec85lpGEC32Q5gfywY/snkEA2jZVitG1TTES2s6CZNjtbXaMNbE64W9fhtdOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHubnyntV/yFwsGA3ArFxwYMoXxevox4VlOVI4hcDe/vJdUWnqQ
	T0XkJOare8aW5pvA9dn2g92+A5AJWYD3aL9K7RQGIJv1G2CN2cmu5ohq8nD8g2xUW4+3hgJnAZ/
	rxGcIxnX4OrHeM9jhuILQrAzId37ErVk=
X-Gm-Gg: AZFdTZfoaqhgybYrvtJih0AJigGWK+hbBy6/uyg/uBG4lCBVg0/xZNIBiC/6hE4iFjY
	mxFeKyhy/2j7DdULionc3O/YS66uS2FuBTld3AJnHesosq9HVN8LWlE/A83H7WZvXpTzqDSanUw
	OonvU1MiiuC0ezuKsXC/0LhMcKv+14dUyPydxA3zDitlzmAnRJmEgkADJ4bujTEoThvMv5LiRO7
	n9j0rqteKj3XF/AcjI5bfZ/E6nBx4Ik8S4cUxXtbWvCEf6kUEZ/WqRJKcrBMYLpI6ev4GU8Z+mb
	FhqLvPTO6KYDoX3F7GgqwEUlmGIIBTfPJk1V9meNvkQU54DVb0RGqY/YI+9OSvNYOR5yB8pHkbj
	PBsPT0zeqxwg5tquhNbZWHo/+IjdqjR3I58iOl8jM0w7UgAZQ9L/3Yohu7w==
X-Received: by 2002:a17:907:d301:b0:c55:90dd:4ab0 with SMTP id
 a640c23a62f3a-c59ea5fd70cmr495704966b.1.1798092661060; Wed, 23 Dec 2026
 22:11:01 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220133943.1347593-1-16567adigashreesh@gmail.com> <20261223203401.GG6642@quark>
In-Reply-To: <20261223203401.GG6642@quark>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Thu, 24 Dec 2026 11:40:49 +0530
X-Gm-Features: Aa3M54paJ5S7wmuZ9YflKDVx70cxPI1neFhUhBruFpFzTb1EuRkDUuD3P9Mv02M
Message-ID: <CA+-x59ZhefHq_B7fZzfN0=MNJzUmRcKC9ta7ZPp4LCmSBbUNjg@mail.gmail.com>
Subject: Re: [PATCH] lib/crc: arm64: Replace rev64+ext with tbl for reversing bytes
To: Eric Biggers <ebiggers@kernel.org>
Cc: Ard Biesheuvel <ardb@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

On Thu, Dec 24, 2026 at 2:04=E2=80=AFAM Eric Biggers <ebiggers@kernel.org> =
wrote:
>
> On Sun, Dec 20, 2026 at 07:09:42PM +0530, Shreesh Adiga wrote:
> > Load the bswap_mask vector with contents [0xf, 0xe, ... 1, 0] and use
> > tbl with bswap_mask like x86 does with pshufb for reversing the bytes
> > of a vector to perform equivalent of rev64+ext.
> >
> > This improves performance for 4kB input size and observed around 15-20%
> > speedup on Cortex-X925, X4, A720 cores using userspace benchmark
> > for the same logic.
>
> Could you clarify whether these results are for the p64 path, the p8
> path, or both?  It would also be helpful to test smaller input sizes
> such as 16, 64, 255, and 512 bytes, since this adds prologue overhead on
> every call.  If you can run a kernel on that hardware,
> CONFIG_CRC_BENCHMARK in crc_kunit benchmarks a full range of sizes.
The speedup seems to hold for p64, for p8 it is lesser (around 5%).
The 16 byte case seems to be slightly slower given it only uses tbl
once, 64 bytes and above seems to be better with tbl.
Given that it is based on a C implementation which doesn't map to same
asm, it might not be exactly accurate.
I only have an Android device without root access, so can't run custom
kernel to try the crc_kunit accurately :(

> > +     // bswap_mask =3D {0xf, 0xe, ..., 0x0}, the tbl indices for rever=
sing
> > +     // the bytes of a vector. The first 16 bytes of .Lbyteshift_table=
 are
> > +     // {0xff, 0xfe, ..., 0xf0}, so load from that and clear high nibb=
le.
> > +     adr_l           byteshift_ptr, .Lbyteshift_table
> > +     movi            v8.16b, #0xf
> > +     ld1             {bswap_mask.16b}, [byteshift_ptr]
> > +     and             bswap_mask.16b, bswap_mask.16b, v8.16b
>
> Since crc_t10dif_pmull is expanded twice, movi + and adds 16 bytes of
> .text to save 16 bytes of .rodata, while adding extra instructions and
> latency to every call.  Did you consider storing a dedicated 16-byte
> .Lbswap_mask constant instead, or did reusing .Lbyteshift_table measure
> better due to cache footprint?
I observed that we have 96 bytes of fold constants and 32 bytes of the
byteshift_table. So I thought we could reuse it instead of adding
another table which is only used once. I didn't really observe any
measurable difference in both approaches given that it is done only
once at startup and amounts to a couple of clock cycles only, even for
small 16b cases.

At this point I think for reducing latency we can use another
dedicated 16b .Lbswap_mask storage and avoid movi + and. Kindly let me
know your thoughts on whether that is sufficient or if we should move
loading bswap_mask inside the 128b loop only.

Thanks,
Shreesh

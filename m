Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796141681;
	b=b3fnZ3hfifv/avj4jQw+9ZNpxJJbAyNTdA5AXyMEXiNtCx2mIk5hBamRf+qRJmIYo1S9
	 ANPZPyKme7s3nNMcFFlBm/FhyhgxIWohwtBTy7qpxNEiF4BOvxqq4/5k9HXyPZl1SvMvO
	 K9WphKyBitvhASzlOwgVNbjFPSkgEkLZCPuR2AgFRUFEDsMH6NQKqoMido4K1FMljqqj4
	 MbwwWeit9Fy4aHMYMraCjTzPNItpRXZc7fj7At3ss/tWGYtjyxYRUi2W6MVgzpXom0LyH
	 YKyDy9OgQsna/rmHIdbaNmcWgfYfNkrTQ2lkJEmVo7JeFIHmmjHmvaZggbkNYYXkYGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P7k0R8k3NjCjxKBHRlHZ92xGS+jHpBN4WZijc32ro2Y=;
	b=mDz0lMcZHbp4v3bq2q6rQB+KbrcagMWUiDck9h63sVO01Cq64/eJjlwsIUoK3qwn+XDR
	 bBPl8//KnMvcdtiIEgSQlclYgt8/6UJvS6ujhgrDGQlB97wbmW/2zBfmPH/Z9RGhwHT2A
	 Jh084cnSDul2ZpD47/CwXn9dwhrAfSchUYriFlUnxad7hsy0QajirZt7F6SyuwYlVq/HO
	 ZnVTO3F3b2C3qs1SvqC0f4vaaRGpJxpN5K+/BgilLH07YQXKVKGebramg7Qaq+r++xXGO
	 5JbLBmMnpFbhe/s1QIeuPsfIKF46QB8TAn/zCnVQDvr1Bkq5j9hoapl50xaGYm2dA0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5XMIkQy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE54606A31A
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 16:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r5XMIkQy
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c516a192844so1427831766b.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 08:14:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796141679; cv=none;
        d=google.com; s=arc-20260327;
        b=lstR4oWeF7N59GLqFpBs7OmuHKpH/4z0S9yVcHhWBZftzPxPTxWAB40wp5Bt0ZbQgb
         ODtSKISTpUV7VEFpuTZc89CbTiLZBhGczLGbvKsFSb69xLjlbJUhl1keK8hHBovqkpat
         urpIWBmYKp4iDatpq8GdjHJoRno11BbbcJ8Uc1ulJHB1YnW8dlfXRDaFEby7ERcgumhI
         cS2bQKpHJpNnpKPYUKDDUwXaMND+HwVHY4ILGohQ2x0phJvDru/CNti+eV78BvbvnR/D
         vKHPwcRNYS0UdBZGo+2lmAYTOl3T41dQf5IfiJVFT/qkS4ANnuyWCab+oBXmA3tLzhE9
         tKqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P7k0R8k3NjCjxKBHRlHZ92xGS+jHpBN4WZijc32ro2Y=;
        fh=SjjDro/ljuW29MZLHNarRmXTuEn/EQachxt3he+cLDs=;
        b=UwLyyNbOTuNUND6KjRuqytH5aaRfq0sZ+UU3NpBxJhNucRdDyeS3vU4pVKXsgon2l8
         QLD/EZNWKApj7PKcHBrsl+OOiRcSo9oHD/XMHICNArsxFHMq+5I+knLIQ/VrVsocXJmZ
         jmrQQf/a3uGl5vUI1PeJ1grJqMG49JkUACz1zpKW7qFs1H8bSuTEBaRZAg3E2wVXWhui
         3mGELaAnI+KEkYGHbRJ9xHy0zyic85vWtWcpHeqUNuH7A/qGI7tcL1iwPNmU6QLYc9mc
         IE3jb2hR+hRrl4EBpA+H0xcmdu8ouiQUPQLTdNauXgi4U72FVbqDu3ZFRx37o1vzOYxP
         Hl4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141679; x=1796746479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P7k0R8k3NjCjxKBHRlHZ92xGS+jHpBN4WZijc32ro2Y=;
        b=r5XMIkQyP3mBRbiTwq/3lpdlVuztKl13glxmuZHX7xGEUb8ZT1C+AgE0Q2j0iGDLI3
         Xy5bPRInmbzhM5pboVqvCU7mcaMso9XKawNLKhhrKCGpgwkNKwnXyxqFvwSKneof4+Xj
         uv11kEGXtAAve5+yRR6YckzEcCm9pbIYt50FZVdOEslqXwFMeKbxG0N+ilNfp6nfDCZ1
         Z0/ggJhZ1X/Nlro5pnADSNq2bd7q7uUlT8tfoKa19p9N5ZeUbJBl48uqyjmt0Nh/3ZVu
         zYumb5yPDo1rEjJIKNZmfiFCzj5U5m6PDL3kL6gue4YniB8bsNzr2KSwQlznuoXZ1/Mw
         qPTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141679; x=1796746479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P7k0R8k3NjCjxKBHRlHZ92xGS+jHpBN4WZijc32ro2Y=;
        b=qz4gYDgu+tlBWspLFY0ltMYU6w3aq2p17cpKfWQ+2Td8HX7EGCz/duajuBWGdCYXOf
         i8g3xrmgzjwfIdCLVqsLR0CbjFhJDHqujNHBbrNQ4Qt82VALPS6FCMaum3uGI4IrqATm
         2K6UiHyzxEk9LOcfTAHzECZgB0myGn7x52pUFTy/x/A+ohLG+AaYEl4YMbHKhx3rsju5
         LalwhXzibQz15PlnNYGh8alC0Twuf9fwGfRYBGGNI/RUEAtxYzepfWxWbzVw2ysj7WKk
         WLXpozJVjeaorxNAWr2esWqmNnAAuP0se39QkUFl8227nRk44fxs/CH3mKvZwiW1eaAm
         UnGA==
X-Forwarded-Encrypted: i=1; AL+hErEOa7e1nVfJAly/4r5Uoe4j8ZfoydLuJ1twVfrNxf/JfJypxlr7EUHj1IfqwKABTJ6YXdzVr8/03i0zflE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TTd4kxtkYvSySBHo8moK5Ag5KVryQCtN1jXkMQM2zdInwOqk8
	dlvAKe14I8a4wdNHUSj1N0J+QIPh+mnGrDM8rnGubu0XizGUnmkvFJDIgEhtZwR5Xz9hCm9Q7B7
	65m3zMcZiluFq2THGBaqqMeirlqz3PYqUEEcn
X-Gm-Gg: AZFdTZdbVj9xNyH18t3HE9aQXXNveHFa+gMpHLO9fk4rJzxwbiN9MJDKLHFqNXhZ/1t
	y/cO70ltcPGpLQLFdP2J4HfJLOFhHJCR3TSdlWjTjMwj1s7FZfWtDV4TMo8llZZe0Bt9UuCP10r
	/RMjG4kwspR0CQoIAY9PDUSGdtA6oUHAq3owAMQWiS3mFPlQeVeyoxvWIR1fehfBnv+dyU0NvxD
	dNVKP3N5Jjt6A+qNM9IgLZOwSWXOKI0Y90ZkLOnEemgkJmRZwr8+mK3smvVxUWhFMpkghmN5EG0
	YFmTF6cTiMGCnS0bo5P9+Fvh8gSAI2dwkXy7GTSg0RvWhS/Yw/g+2wrMx0lnNOuneOTgBOlOda8
	Ek+jhlhPGlzWAzqxLLBoDrZF4qbCoRW6C2zmX/6g8t+pp8Hv60UdS+NLx
X-Received: by 2002:a17:906:418a:20b0:c50:9149:48e4 with SMTP id
 a640c23a62f3a-c513a5da8dbmr2587648566b.11.1796141679467; Tue, 01 Dec 2026
 08:14:39 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201130244.1490096-1-16567adigashreesh@gmail.com>
 <189970d3-d56f-4a58-a4c9-52343f18952c@app.fastmail.com> <CA+-x59bkvk6-T9tEayG65NpYrAGUjWEOkptttWhFEsEj2=jcnw@mail.gmail.com>
 <99f8ab26-4e80-4baf-870a-002c82a5c389@app.fastmail.com> <CA+-x59ZLjoR3eBnW1XKg4z1_pg7Q04pP2PmyE3DdO_NxbfM5+g@mail.gmail.com>
 <bf801287-53fc-4129-81bb-a67bddb5ab61@app.fastmail.com>
In-Reply-To: <bf801287-53fc-4129-81bb-a67bddb5ab61@app.fastmail.com>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Tue, 1 Dec 2026 21:44:27 +0530
X-Gm-Features: Aa3M54oNwPCz2-zyNi-lEUJcdL5VHmsvm4vy86fdcGJ_NNdbciDKM4W2x365dv4
Message-ID: <CA+-x59buc2M9RsaYnw+T2_SaqrdyZK1Kw+QtCPHWe_m1PUpXpQ@mail.gmail.com>
Subject: Re: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, Demian Shulhan <demyansh@gmail.com>, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:31=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wro=
te:
>
>
>
> On Tue, 1 Dec 2026, at 16:53, Shreesh Adiga wrote:
> > On Tue, Dec 1, 2026 at 8:27=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org>=
 wrote:
> >>
> ...
> >> However, Neoverse-N2 is similar to Cortex-A710, and the latter is
> >> widely used in big/little configurations, where the MIDR based
> >> logic does not work.
> > Correct, A710/A715 have similar pipeline as N2. My reasoning here was
> > that this nvme crc calculation is more relevant for server side
> > datacenter cores which appears to be homogeneous rather than
> > big.little systems where MIDR based logic will be accurate.
> >
> >> I'd prefer to just drop that logic for now, and enable this code
> >> for all microarchitectures (assuming the 4-way version with EOR3
> >> does outperform the original code on those cores)
> > Based on theoretical llvm-mca analysis comparison, the clock cycles
> > required for EOR3 loop body was more than the 4-way version with EOR
> > though (about 12 cycles for EOR3 vs 8 for EOR). Therefore I am not
> > sure if EOR3 will be better on those cores and I'd guess it would be
> > 20% slower.
>
> 20% slower than what?
The current 4-way PMULL version.

> > It would be great if someone with access to the hardware
> > could confirm the behavior. Dropping the MIDR logic is an easy task
> > and I can do that but just wanted confirmation if the potential
> > performance regression is not a problem.
> >
>
> Are you saying 4x+EOR3 is slower on those cores than the 1x version
> you are replacing?
Probably not if compared with the 1x version. 4-way version is better
on all but low power A510/A520 cores. However this patch is not
replacing 1x version though and is measuring against the existing 4x
PMULL version which is already reviewed and part of crc-next.

Thanks,
Shreesh

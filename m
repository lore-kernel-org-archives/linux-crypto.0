Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796140396;
	b=UkzxzRVexRYyaSsUj7L3cuBcnNY5w8FshDto5CbUJL7TFy3nvmHip6lbJNfbFs19U/fM
	 +gFqZPWVLtLi5IVbDo5pQ8of6aSwVq/ue5gkPAwJQCMxuEFfgDVHd+M7Oe5gI4VaG0JtT
	 d2ZTSdoi3GPbzpg2eFp9vgKWKZqic5cnh3uMr6jqP6vlR/85Wj8XQQbk36rvu6DaKfoS1
	 tR0k6QECqsaS1zhZ6IF6p/OP1cuGkAH6+y26Hij09l8cRB880jhHKIFH7TK0/gs82c4i6
	 /jIgjUNqEORRDuVa3yaI97aULfIKWCsYkBy86VCkRFTK7eFFyW4521x+E7mHjdZArOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EiMF7FLFBnu8uCq4tiU9SgRH1kMrZwxTqTq6il13DvU=;
	b=WWHb5Y2XqiTRA9Ms3bPXHcjkdSwLKTINhiQt2JWfbA08fjgjSDOzOaygIUMOKzNTghf8
	 U/cF0prnptzLT6lv5PJKKh/N3OcJ6TjRuYp0VJtcRdGOKcfi0CIUpE/x0aAIzYs2XVAh7
	 GtXrgHYao+SdFI+xCHz4rCBCDrRbuSuNw1dNwYd1MQNedvjNM6aTaQQY9+dfaqGRijSrX
	 YJdDKyp6/ZOt7NarmrlVFzf9ju4aMLO9MwyU0PnfusEG65xur/WGyGDPu/bNHL8JM3neV
	 wZdU9NvK+zSf7IXZbyoGpoOr4uje+zBcUMsR5Jn9A0nG4SVEVhDFFbGw4xyPgohnARQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a7xn/Dd5";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDCC606A325
	for <linux-crypto@vger.kernel.org>; Tue,  1 Dec 2026 15:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7xn/Dd5
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c50e26763a4so1065872466b.1
        for <linux-crypto@vger.kernel.org>; Tue, 01 Dec 2026 07:53:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796140394; cv=none;
        d=google.com; s=arc-20260327;
        b=KBo5EAdPBfMdNplhrdwDZxE0krfYMzhJOditulHFeCUuGv2y1w504Nm3oWlqETWauf
         X4NH4PLLS086aeM30O26HaPMHngk21N407dUQvoh0cfp/uArcC18gERMojWBVOfwOncw
         POgJ9unI/nmDwGcKTihyxiKlglYqlxKfowtSbBZXXgkhGMeyBP+q7+9yFLRho37QZDU9
         rUeMgmML2CttInVfSD7YNmlRExZTmqNNm/ZwDi670hHKs5F97RqJtL9eX0wYb/G2sv2G
         CWZP14sm3r9ntE2t1gVaRDq8RhY846LYtDik9T4W4h4JrhqW7XwbPDkCsB4B7Bx2Szxv
         QEkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EiMF7FLFBnu8uCq4tiU9SgRH1kMrZwxTqTq6il13DvU=;
        fh=dMv1VjMg5pMH1Q7dQR6ZSHXwxz33bBB9LnHGXOViKZ4=;
        b=P4QS6XmYqFJJQF9TAuoI5gsDbwRHQebWmozsIadqYcaRQozcAubRu/Uxy8PWqqMDcK
         ix0QrGjhhlcUUwzYMHTpS3ZzNRJ+akcfBw5ReMlffy0dAF4ZG5T08rZ9Of1e61Vx7TOV
         8kXd4X/seuoSklRvOrNzLNcmu1XHYxZgVGpzlYEvF89e0cq2yHxjA6/SKceldu80UEUS
         Uvc6Sbk+RSphPghgv845BoVKm8gbC0smzSPpTUhmqOqwSwryFk580+f4WARxj+2r2/wS
         zO23DMisS0zqohr75dWZ4Cfwcd21WU8snBu0MGHT7TS2G3dO/05zil1cNs8KxAEEaZ4D
         eGtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796140394; x=1796745194; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiMF7FLFBnu8uCq4tiU9SgRH1kMrZwxTqTq6il13DvU=;
        b=a7xn/Dd5OYoZOM3DEAMF5EII/4vopponwM8B7HzhNmYi+6+StiQys5/ciX9j1a1P8N
         lsA5dZozQf+tuT/1S8sCR/Nbh2ObvESbvHYlCb9I4CsNCRyfTKJ3xq1wzFBzA2m7OWHP
         4EbC0aQ9G7FLRY0Bduosjcckz0bPGRFmqHU+VtC9UhMY0nj5CFuEgWQVqUxg1P/aiCJQ
         plHaz0GvLqIFBcwRkqLRM2yE4CmS0/i0iBBxc4YIAm1kLj2blZkknmHfz6gfJFfJi1C7
         G1mYQVWrCwKdeECR8d3guypcRwwhNKnSDJUbMkjUu3UALjBW4300T0QSNYHU6zMnDzv9
         twlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140394; x=1796745194;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiMF7FLFBnu8uCq4tiU9SgRH1kMrZwxTqTq6il13DvU=;
        b=JMUMT0p4ZrG1aHT2vDrqoXOVDvXaAYo4DJ1rH9TA4KT8ECN8jKqmu62WfSOEqRQSUe
         F5BSERfjg/pfjiKGdiCgxgweBFyEhMNA5y7pP3BTFrbkn+bsoR9GZ4OStgo6+y/14/uS
         h1x/VR65lD/APWUbDKRz/TudzTq4giTRV8yA88p92ePY1XE+PN4p4JZuFnp92AdNfR/0
         HNGbdZM1IWRfjfTrZcAuc4p36sJ5gTswQM2VmsycJT97V7mKLpFVRGZw4yHLBz/vV+yG
         JPmou9c7rUNhmSbhqN4gZZuXVAYyD+rAFR5ldtER4pTVjI/aJTfXfLN5x2CihpA6JYx9
         iD8g==
X-Forwarded-Encrypted: i=1; AL+hErFTXPirCekGW2buybW09vMNNUhnpo1EBBvNKNoMSXkx1uOpr01woxP6VaHd2sbUJUgPp/oLwR2SBpzNUcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TXQj7KaZ3WEw6cjd/HFD68785Y0ZhQp9cCYZsFUuejPYtMFzZ
	iEI8XJm2jykx1v685mj0Xu2ASD2Zp47Wbo7756irowmxTKLJ+3PU2H+R/n3j+icKRXJx4Rb5Rmx
	xglQaQG07tjuSBkh/N3DjguuYdthgACY=
X-Gm-Gg: AZFdTZdfu9VAZTpbNdVCVg/5Xb20guQ4leYzGuNfL8FJc5NbfsilklSy559b0XYZJ2H
	3NmYM/egovXvvKtvzp/THSeTInSXcYveuk2bI5BSNKslrNRgrQSgXBNT7jNWTevCJkQY6NEQTqy
	r0gXFTh8upmQO5NWQfD6N1nCybiutKaY+Y6oRjTVs4Kb9fcjwoyURbUzeXlONZHiL5LZpbK63zK
	04I0XnelP3HIIEb3iF3fROHqcQVyV/WyXjPsYFpy8laMZuw1pK+MVYuzdapF4UNhbDgeJJB7rHr
	Qo2r6SxBk4UvHZu+FGjx8tqQhQbF/tNxJAIHozR8KD+xN3ZZ6H+nLQk+q4uOPWbNmwhtpx0Hda9
	wcE7r+BvhVwicdR50PDUFkOpeQy4r4NA+Vf0=
X-Received: by 2002:a17:907:c13:b0:c4c:c997:8711 with SMTP id
 a640c23a62f3a-c513ac67123mr2874666866b.38.1796140393767; Tue, 01 Dec 2026
 07:53:13 -0800 (PST)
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
 <99f8ab26-4e80-4baf-870a-002c82a5c389@app.fastmail.com>
In-Reply-To: <99f8ab26-4e80-4baf-870a-002c82a5c389@app.fastmail.com>
From: Shreesh Adiga <16567adigashreesh@gmail.com>
Date: Tue, 1 Dec 2026 21:23:02 +0530
X-Gm-Features: Aa3M54pgwbtpf6pA5Deqk2-uiiJ0wZLh2yHE-cPfX1rWUC2E9sHl_cBbQOiW_Bs
Message-ID: <CA+-x59ZLjoR3eBnW1XKg4z1_pg7Q04pP2PmyE3DdO_NxbfM5+g@mail.gmail.com>
Subject: Re: [PATCH v4] lib/crc: arm64: Add NEON PMULL+EOR3 crc64_nvme implementation
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>, Demian Shulhan <demyansh@gmail.com>, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:27=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org> wro=
te:
>
>
> On Tue, 1 Dec 2026, at 15:38, Shreesh Adiga wrote:
> > Hi Ard,
> >
> > On Tue, Dec 1, 2026 at 6:52=E2=80=AFPM Ard Biesheuvel <ardb@kernel.org>=
 wrote:
> >>
> >>
> >> On Tue, 1 Dec 2026, at 14:02, Shreesh Adiga wrote:
> >> > Add a crc64_nvme implementation which benefits ARMv8.2 and
> >> > later processors with the SHA3 extension.
> >> >
> >> > Usage of EOR3 from SHA3 extension improves performance by 20% compar=
ed
> >> > to the regular PMULL without EOR3 on Cortex-X925 measured in userspa=
ce
> >> > benchmark for 512 byte input size.
> >> >
> >> > Move the existing PMULL implementation into a __always_inline functi=
on
> >> > and instantiate it twice with a boolean parameter which controls whe=
n
> >> > EOR3 is used. This is only enabled for AArch64 since the SHA3 extens=
ion
> >> > is not available in AArch32.
> >> >
> >> > Use static_branch mechanism for dispatch in arm64 and enable the EOR=
3
> >> > variant when the CPU is determined to be not slower due to EOR3 and
> >> > PMULL sharing pipeline stage. Currently Neoverse N2 is placed on the
> >> > list to disable EOR3 based on Software Optimization Guide mentioning=
 the
> >> > pipeline V0 being used by both PMULL and EOR3 and V used by EOR.
> >> >
> >>
> >> How much slower does the Neoverse-N2 version of this code run on X925?
> >> If the marginal gain is minimal, we should just avoid EOR3 entirely.
> >>
> > If you're asking about the speedup over the existing PMULL version
> > with the 4x unrolling changes then from my libbenchmark test for EOR3
> > neon kernel reports about 20-30%:
> >
> > For 512 byte input size:
> > taskset 0x80 ./main
> > ------------------------------------------------------------
> > Benchmark                  Time             CPU   Iterations
> > ------------------------------------------------------------
> > BM_crc_pmull_4x         18.2 ns         16.4 ns     42910400
> > BM_crc_pmull_eor3       13.8 ns         12.4 ns     56780209
> >
> > For 4096 input size:
> >
> > taskset 0x80 ./main
> > ------------------------------------------------------------
> > Benchmark                  Time             CPU   Iterations
> > ------------------------------------------------------------
> > BM_crc_pmull_4x          186 ns          168 ns      4408797
> > BM_crc_pmull_eor3        138 ns          126 ns      5618737
> >
>
> Not sure I follow, but this seems to suggest that adding EOR3
> support to the 4xPMULL code is 25% faster right?
Yes on Cortex-X925 it can range from 20-30% for medium sized and large inpu=
ts.

> > I'm assuming that even 10% speedup is considered valuable and hence
> > have worked on this submission.
> >
>
> Your contribution is appreciated, of course, and 10% is a worthy
> improvement.
>
> However, Neoverse-N2 is similar to Cortex-A710, and the latter is
> widely used in big/little configurations, where the MIDR based
> logic does not work.
Correct, A710/A715 have similar pipeline as N2. My reasoning here was
that this nvme crc calculation is more relevant for server side
datacenter cores which appears to be homogeneous rather than
big.little systems where MIDR based logic will be accurate.

> I'd prefer to just drop that logic for now, and enable this code
> for all microarchitectures (assuming the 4-way version with EOR3
> does outperform the original code on those cores)
Based on theoretical llvm-mca analysis comparison, the clock cycles
required for EOR3 loop body was more than the 4-way version with EOR
though (about 12 cycles for EOR3 vs 8 for EOR). Therefore I am not
sure if EOR3 will be better on those cores and I'd guess it would be
20% slower. It would be great if someone with access to the hardware
could confirm the behavior. Dropping the MIDR logic is an easy task
and I can do that but just wanted confirmation if the potential
performance regression is not a problem.

Thanks,
Shreesh

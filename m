Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797976706;
	b=TJ0qX8O+OFcGhbL8/WRwW0jwT1MtALsOX2bduopYxfg+55dGLTabsa4N8zq0M8AVs8yy
	 go8UdJ6FK+we1JNRRqHBsRKO6ZJ44XUJeFuDsQHZ8PslnGXj67aVwV2qNJw18jDAqX9h/
	 OVq+oB+WwtijiU+VGx6r8r2qvNVu6Eheuu4M2xcpIdGtfwHsxuj97Md2x6lAVcQJ3R3wP
	 vT0Vhbl9OyRMlTmEq6R+8qB7tFxYU/W8XHIHRvYnuNnKyEXlR/VnKSPI68TJT62Cev1zq
	 GbeoOxU0zbmCbtYn8mPBniLdeZX94Ufc+3okFwEMPmsPEGY2MVIHrXjtMXzo1Ks8rJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
	b=HT6q9zDeRCbjFbIzpYM+JobN4UnwAWEB9h+7f2V3DkSqPweykzU+SQRBEownvdSBLO2W
	 Xh9zYznmHRrioJ05UHQMixHNxvmA/nA9jVf8hslcByAoSsorohpXcsamqNSB4PoKpr2TQ
	 KrxJCuy+lhrVKynl4E2efpI13YcuGv51PFkIlKqGsRK+nUySu2NzZWImspHm3K+fWehK4
	 2Mw7d8oEVjdOh8+1vErFMvfg8zVRM8yQ7r1cdgZ/c2svknVg1jYTRCTv+rcdenH0Iy/s5
	 1zVbTE3HVBs1l0U/aI6v1hG2LEwOfOzwTBJQuMNc+LUGvxbr8k9hLipCFy3YXJyAkLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew6hRrFB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFEE606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 21:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ew6hRrFB
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c5c2c93c16so206836e87.0
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 13:58:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797976704; cv=none;
        d=google.com; s=arc-20260327;
        b=CUunDEx62xk2Rj3NnFmH8fcV7+QM2SiW2vfJzmsbyeafqW+DxIRWMCmPFzhBB4aX5N
         /zSCoN2Gvox5Rn7PGNkDfyZSqEnZWacicWi+CGP7j8K3I0eWPZbmnA6XWUXAlT1WWim8
         YLvvJ6EzZU3Ubdd7KiVDE8kkfl96J6EmTUd2sDwK2lua8V2qfeoiG9xizftYwM8sjIy8
         qKODQDbMCJp1jKjVC5Q+zKnSHipeKHPxDVqYf5K904ASfeV9cVbARRC1zrI0Ikaqji6/
         2ua3uI7fmU9UQFCef5s8MbYkBEstPU2qMsvtx27jBYxD7qrgEiEdwSn7edp+ZdtydMW7
         LDWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        fh=gjPmkGYz2AcV0eQvabd7pe2+6uEKB6WRA8EPL/XwW3U=;
        b=dUR6TbghiuIt0kMpDegWNSU2Qc8EtZy/bTdclBRkr4YCteAikEHq2srQXTYCbY2y9L
         DiYO5GvdJBt1AMs+T4p4Wiqpt8vRKBT8dT5UaDVnHWBDtvVHVI4lTZdFfeRksbMyM+ea
         m1+OcwCqsCrHbdcibv6X+Y2BmUkJ+FSOQF4pQxj1JgYgH2vzS5jA9SjJekhbLlI3rCgt
         041CfBkreSgz5WGc8u3cs67uSyZZ+y8PTmj1vQ2r4vb2GX7JksWR4dcImo2nwwwCof2/
         3ZhbD82XCUH4k5/kGvvvg6AJp09EZXcTwtZeIsniP3O6IcYBTlCoVM7MgTstmZHnB/tM
         imnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976704; x=1798581504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        b=Ew6hRrFBhq815aG4D7P0XHbCG5oVEdo+2UJKXjv4kxs0dC3o6wmE8H8YQvlM7T+hII
         kfCCTjVmJ/nEXBD4bX5MaxBacvwtVeX/UUFTDuJKJMG2yPSIxFX/DunIXH5epY1wCoin
         CDuXf4HwsvVg3F9iKqBknqE4i9Shiv5FraoZudqdrZX9g9iBsKOUcvgW0eHHfYC1gWsC
         1Mg0hye/tVOx/QHjOXrUPXUlQDtXgLzP+STNAsrZ5Re1fUraaiyXajQ1kSoAy19iqGuX
         mGjj2E2YQfrYU8VtEA16Oe3ZSR2I+3Z6ZFZ61SGjWzh+1FAuKyqpeySj9z5bqhgFLs5+
         g7iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976704; x=1798581504;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nSRP56E2Wvufy+fYADamp8Sj8Nng+wzgRDUNjgcODsg=;
        b=LpNTTieQKgztdA710UXcfJX9URZBCKWImRqBeHTXz12ZEoBpgsBpNxJaCuvVbFoykK
         DfM9k+NMwjZ6ATVKtErCNwKI5xJZKlxp+7Z4TmbkcaMINKRrLoSv2Qu/0/lpyFyX+JRm
         KsG5a7Z/8dVTqieeMT7Qu1z5ye+nAgDwbd8uXWsxKFGp4No3Na3TIdzXs4xM2y3dKzOX
         kYEHGQdQOMVGGTQjfteBLdGcxSqC/kxEUlv/axGMPqOrZO+7NWG3oTvIGyjYdwCzsFXV
         8nPvEKFPRB21DBredGhaEwagwUQhRJOjr7D3dBX9acE+oba4QNIOnG7A0XOAtC2oq+jz
         hC7g==
X-Forwarded-Encrypted: i=1; AL+hErEOSsoxQauLXwln/amoO9onPyP66oqFlRhP4vJpRKZnuMlpp3uP1qhSjSfXZ8SdRb6qRJ7nggxw0BeNi2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhCk8pa15JSzJIfLePuqysixMfCnGxyb6hel1QZQ2ecrtnmO7E
	pW/K1BD1LPs3TMiRjQF1ehFSBfDgcP3/C/tHt9ZdNeNQZQTbsw8GHxirvOiixMXcfs3gFUUCQ/3
	9N1k7o5AmhbygRh0TIk1nJPXKuNsXwDg=
X-Gm-Gg: AZFdTZeN1WA3rQmoEbFC12kzGY5ChA8FUy94pPdYd9vjzjhelJM5Fzu6lTgqjVk5l8+
	gv+/K+lvrcKHgrVT5xy9QU9EDRboiHAyXaMqBNGoPgdu1CivvvlUg2CrQDAyCMBnWXPm/bE5k3J
	1H2X35XXIK9D7u9lr2WLx1x23n/IghWaCECw8tvnxzZUEiHIaULpQssjB4GkB7/Nm7L1cokdczx
	FTUxPhgdDCOr5giOPPsZQcRg46Qhbt9NqUy4vxxRdaC3vozdJh6gmLo0j/mv39ZVhIfSkdQbQwZ
	f9uZ6ESY1SroMFtNKsPNEPz4EYCEA7N59sx8n26E0VFzvtSgr6Prr4aEU6U6RpPhsd+nGWBFNDV
	iWK3DPKvOlTr74Mw1h74oY6Nn3jkWoiuZ0wIWueltgYPzsbhHlWEdkC7qaYpnrN3j7X3U+LK/Pf
	jIjpc=
X-Received: by 2002:a05:6512:2286:b0:5c3:35fb:5679 with SMTP id
 2adb3069b0e04-5c5a3d06b04mr658697e87.37.1797976704296; Tue, 22 Dec 2026
 13:58:24 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com>
 <ayq3lrKLGJKSF6eq@google.com> <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
 <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
 <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
 <CACpmpoewrx1gjBJCJXk9-cYCuuUAZhKKcz_qGAzX3D6NaQ6ODA@mail.gmail.com> <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
In-Reply-To: <CAO9r8zMAvxY50wEv9BRNGvTS6-+izXtA1DxVRE3LJKPrc5_xrA@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 13:58:10 -0800
X-Gm-Features: Aa3M54qFPPkO2Q_FniiPGebSyLJY9heBnOqNMB2Y4Cz2OVHj9rS7-KTQjMeHBrM
Message-ID: <CACpmpod2KGWfbiVc0vSWunuE4yzVpwMxn0F62MzaQ3hheYHUuQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 1:37=E2=80=AFPM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> > > > > Hi Yosry,
> > > > >
> > > > > Thanks for sharing this. A quick observation: there is a signific=
ant
> > > > > slowdown in base metrics, as compared to what I see. Are you fixi=
ng
> > > > > the CPU frequency, if so, can you share the frequency at which th=
e
> > > > > cores are running?
> > >
> > > CPU frequency was not fixed. I am not sure I have access to change CP=
U
> > > frequency on the host, it appears to be firmware-managed. I am not
> > > sure if fixing CPU frequency would be representative of real setups.
> >
> > That explains it. For performance benchmarking, the gold standard** is
> > to do all the following to generate reliable apples-to-apples data
> > comparisons
>
> I don't think people usually do this for performance tests, at least
> not people sending patches to MM, but I might be wrong. I also don't
> have more time to spend on this. I did reproduce (minor) improvements
> in sys time with your series, but they came from patch 2. I don't
> expect this to be different with CPU frequency fixing.
>
> I won't discuss this any further. Drop patches 5-8 if you want to make
> progress here.

I don't think this is a logical or data-driven way to proceed, given
that the v8 data I've posted is with a sound performance benchmarking
methodology, whereas your data is generated from an unreliable
performance validation methodology where CPU performance can vary
unpredictably, which affects *everything* you are measuring here (for
the reasons pointed out in my earlier response, based on the LLM's
recommendations).

I would like to get inputs from the other zswap/MM maintainers (Nhat,
Johannes, Andrew). I would also like to understand if there are
fundamental disagreements with my performance benchmarking
methodology, as recommended by the LLM.

Andrew, are there published guidelines for performance benchmarking
for MM patches?

Thanks,
Kanchana

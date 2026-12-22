Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971933;
	b=igpKhwlG4b/yBX0v1W1SFPNZKOgQ9eRoYRGW1pdkXSGzXLI9XStsOcN+kpWiC004KdSV
	 N6qtmkaXxtvnB5h0UXLyZZHNNL/R1mnojwBZCLklz2IdCLyI2YHB1iO2iuZpt6PfK+mZO
	 v2xG1qcvwnbddHkC57d7OvLTrAQa9MsKroenTAN2L389ISPCxeRnkg21W6zTCqkCkEpqv
	 MivMr4pE81eHgeKvbruty+0YL41HsJJOLjYUaJPH4qTdN4/Hk//VNxtHybMcacYkbndbn
	 nXZLWAFwBM7ZCB46pXs98NPem67FsrI7VfW6M/eXG8q2eA4wsWQgllvYupML2hS2+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971933;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F/lwbbvPUnYJNDyIbkPcEFQ5zrnhUHs7S6B36oHIBTk=;
	b=ONm2MXPEzJ1BvgMWc7sry24MbbT0mYq98vUU81XlXTLGGP/O5vaURCPGuVlX99RoGhS9
	 fugdMZowY33VU4NvNaiIpUahrQvJR8NQAxWCi/tfVOCoAFVj86qKPSiYgP2iSMeWLFjhh
	 MpA6wx7rwlTY8ZJr4Wrz2W1E7mYb0PQxP1esa8mVvKMTmRmcY9V+Wec1zI1mVcFdD03jX
	 H0wyG7vh/f79NN1nU/k/beBmYm7rYugEh8ubXtvJmnM3GilBK5CAsSZK0HWqHPjO2QWV5
	 wE35nGEUZmb/P/3+ffx3bDHlifCxeXWF1rnafsrQ9A/gQBjuq0VzsmrmhaxGFqc7x1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3ZodjW7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75D1606A334
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 20:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3ZodjW7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 847AC1F000DB
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 20:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971933;
	bh=F/lwbbvPUnYJNDyIbkPcEFQ5zrnhUHs7S6B36oHIBTk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=o3ZodjW7vEawZDZ0v2UgWVXMwgXG1sOMs9Q0moOwR4XHQ9n7wrIZAursznCMSjz/u
	 EfCvyRWDvKNk3cTA5qmKucriATHo0XZEhw9f/q18EKuvS56e0eKXg2KL+1TabUoVPN
	 ZpTvGisxaIG3UGkwOrPIp65atwMHyQe4/4MApgHq16B21oZVkT06O3L43EgftWMXrH
	 9S7JBzIhlYrRRvARrpnuPZzBablmlJ/B2t5RPdxtBULHz0kWVDQUxUnw/etqAevHeF
	 4bEwBZMknFx/jMAk0mz029R8apuKEs22bQJFHM/J+/wMKR/dAOS0n6Jh9G9uwdfCzC
	 PUQtzI+hwfUVA==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c566cf8359cso200621866b.0
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 12:38:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHlZsKYYKFtepV5jmrmWjlQfzzacMWSryzy28CYYJY07oosDKrA17rXTamEqSrjZybNS5CpGW3hsmVS+p0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3wvO9KQ1/pmdbdX2lYSnaBkohR5x69TXPwD0Cd+LyFbZJnmrL
	eedlDINYk0pMhk4Qd3dADn0Xmd6Rt8Q9/jqL6cMuyuwT3eqQqfT3AwhldzPu4chujXi6iAxjCnD
	pYGPcayW3ahvAGZxAg1V0DbQ3fSD2OTU=
X-Received: by 2002:a17:907:9411:b0:c56:7fdc:e36c with SMTP id
 a640c23a62f3a-c59ea7f8d24mr240146066b.25.1797971932380; Tue, 22 Dec 2026
 12:38:52 -0800 (PST)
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
In-Reply-To: <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 22 Dec 2026 12:38:40 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
X-Gm-Features: Aa3M54rN_5U5v5-bLyE-_3aEszzhuetns7y0fzY5STDZ8nIF0Tt9_rGrDRfEITU
Message-ID: <CAO9r8zPnMrOodssRw2vw6DLW5R1S6sKOxan3g-ms3SOR=fEXyg@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 12:15=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 22, 2026 at 12:11=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> > On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> =
wrote:
> > >
> > > On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> > > >
> > > > v8: Batched zswap_store() framework with compression batching
> > > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > > [..]
> > >
> > > > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.hig=
h=3D 7G, tmpfs:
> > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> > > >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> > > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >  Kernel build            mm-unstable    v8 zswap compress        Ga=
in
> > > >  allmodconfig, -j 94      12-17-2026         batching             v=
8
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >  real_s                       792.40             786.93         -0.=
69%
> > > >  user_s                    45,218.93          45,223.00         +0.=
01%
> > > >  sys_s                     19,609.18          19,056.00         -2.=
82%
> > > >  zswpout                 308,609,490        302,862,583         -1.=
86%
> > > >  zswpin                  149,674,096        146,199,176         -2.=
32%
> > > >  pgmajfault              147,704,752        144,205,190         -2.=
37%
> > > >  zswpwb                            0                  0
> > > >  m32_zswpout                 770,122            779,214         +1.=
18%
> > > >  m64_zswpout                 527,230            532,531         +1.=
01%
> > > >  m128_zswpout                567,832            577,849         +1.=
76%
> > > >  m2048_zswpout               238,916            233,277         -2.=
36%
> > > >  mthp_swpout_fb                    0                  0
> > > >  mthp_zswp_pct                50.26%             50.41%
> > > >  high_events               1,509,536          1,476,912         -2.=
16%
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > > >
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > > >  Kernel build, 94 processes: vmstats & zswap stats:
> > > >
> > > >                                mm-unstable      v8 zswap compress
> > > >                                 12-17-2026               batching
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > > >  pswpin                                  0                      0
> > > >  pswpout                                 0                      0
> > > >  zswpin                        149,674,096            146,199,176
> > > >  zswpout                       308,609,490            302,862,583
> > > >  zswpwb                                  0                      0
> > > >  pgmajfault                    147,836,759            144,337,101
> > > >  32kB-alloc                      3,132,638              3,131,813
> > > >  32kB-zswpout                      770,122                779,214
> > > >  32kB-swpout                             0                      0
> > > >  32kB-swpout-fallback                    0                      0
> > > >  64kB-alloc                      2,908,235              2,909,640
> > > >  64kB-zswpout                      527,230                532,531
> > > >  64kB-swpout                             0                      0
> > > >  64kB-swpout-fallback                    0                      0
> > > >  128kB-alloc                     2,581,200              2,581,140
> > > >  128kB-zswpout                     567,832                577,849
> > > >  128kB-swpout                            0                      0
> > > >  128kB-swpout-fallback                   0                      0
> > > >  2048kB-alloc                    1,564,567              1,564,578
> > > >  2048kB-zswpout                    238,916                233,277
> > > >  2048kB-swpout                           0                      0
> > > >  2048kB-swpout-fallback                  0                      0
> > > >  zswap_pool_total_size                   0                      0
> > > >  zswap_pool_limit_hit                    0                      0
> > > >  zswap_written_back_pages                0                      0
> > > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >
> > > I had my LLM try to reproduce these results and do a deep dive on the
> > > source of improvements, please see the report below, which makes sens=
e
> > > to me and is inline with what I have been saying.
> > >
> > > TL;DR: Most kernel build improvement (which is minor, but still an
> > > improvement) comes from patch 2, and there are minor improvements fro=
m
> > > patch 4 that are observable via perf, but do not really move the need=
le
> > > on kernel builds.
> > >
> > > Please send patches 1-4 (and address prior feedback on them) and drop
> > > the rest, otherwise my NAK stands. I don't plan to spend more time
> > > discussing, reviewing or testing this series until that happens. I as=
ked
> > > for this too many times at this point.
> > >
> > > LLM report:
> > >
> > > I tried to reproduce the v8 kernel build results on Sapphire Rapids
> > > (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> > > letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=
=3D7G,
> > > ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
> > >
> > > 1) Base vs full series (means across 8 runs each, with CoV%):
> > >
> > > metric        base (CoV)        full (CoV)       delta
> > > --------------------------------------------------------
> > > real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> > > user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> > > sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> > > zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> > > zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> > > pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> > > high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
> > >
> >
> > Hi Yosry,
> >
> > Thanks for sharing this. A quick observation: there is a significant
> > slowdown in base metrics, as compared to what I see. Are you fixing
> > the CPU frequency, if so, can you share the frequency at which the
> > cores are running?

CPU frequency was not fixed. I am not sure I have access to change CPU
frequency on the host, it appears to be firmware-managed. I am not
sure if fixing CPU frequency would be representative of real setups.

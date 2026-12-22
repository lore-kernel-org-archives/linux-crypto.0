Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797970306;
	b=vEWvMBaa9UmK1+DdlkbmUI4mVvHD0UOIZ2c+yjyej0V0pyRT0rqDbe0aD0C5dNwC7tTX
	 PhRIYxC3G24GcEt95aqBbqj+mqymmdoVw1hjIkvxiZMV4tdXKMiglNL5XJrGTEsc1Ryhj
	 f1ff+exSliu3xgxJzSSxyc1fWuDFVKMmb0BEAVxxz4Ej3I94a/JcT2mWRUqSpER0Vp9TL
	 DfDspnDKdDKxcNh+XmlKacxBCzdiFc1d2LQFQx2VDiugoFM18TzJzvAMapzhY8Lht2Jku
	 2aUbId/fGrEs1ECy90Z8orHxUkrdiyt/Mub+acTERp9bYCqCp0wDHb8UzY1x6/85Yag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
	b=f7WSI2L1cqfd1hfh723Z//NMptR2+eT6PpD/yCFt6orm/e1rlfy958xR+sWHzwEQnuaa
	 WHsAeCdJJi7WiXbPFidOCTGL0bb174t5YbJkGNwd1/BJsvd4qGl+Y7So8Wks/wS8en4i5
	 0VsET8+k3S8QEpO9sCKT+8Bokp0oTQVzAWPsqGbqvuPIkRIDCl9bCPdmVmOEpBYmUkfbz
	 riGFnhkBCAZJK9X3e6gJyYZfW/6ts9Ad9tuo8mhPDbeYCwCpK5qPDGPwMfbW5iq9qedbu
	 Om5C4kMoBrasCLwz2Ff9InxemAsIvS5gAF+eR1l/V1g648oLM3+ZPARff6Q9pE6Uk6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqiH2EY8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C9A606A31A
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 20:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wqiH2EY8
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c344338b16so5052991fa.0
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 12:11:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970304; cv=none;
        d=google.com; s=arc-20260327;
        b=Ed7kR6YGiTBwg55CqqKqGx27bA5+0NQ/UWXH0uCSbOLnSOoXlgeHPVfqbfOuwNWbvQ
         tqr+ZwA5QUw43oYibD8AFMEc8hRj/of5RerinmTufuUdtpfheRqzSLaKSiz439ZIrYWK
         KJSKZC6rewqaXO5m5JuPrdtwQk3BEB6fGasCoyXPsjjw1XDZsIhsBOmif8MfhHid3AYz
         5uPrtQqEp48tWlFIPncPNSM1Ea9Cu1BnOVG7qwrv8OYRUrfA2DzR4jM5F5lSqXIcg/84
         PGZp9z1hScXKxnXDP8L4a+NUgclWFfovGb+wjnwnPseOqVIpRxRC+WVqSLbO9/Srpd4a
         k35w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        fh=9Nl4p/aX00BqOdQRropw2wvMAJi6LowuQuzpXjBFo+g=;
        b=jH6QT8u/rH/MW6X8Xn0WFpnw5I0nw4iv+hMNQhZk4T/b+KXVB9zWK2ZKmSknk6XaDV
         iSbLd4p3QA+btC+MY0vaRX84X+9tYeg9LU7gioQHwcrw3QEB56KOBOX4pebOY8UJayxr
         YNko/TcG2dbC/1oerv0dej88wESFJ8cNP6W1UXGuQMETAlPAodWjHbV1zsRzeE3Jj2dZ
         pEF+HmPctBcHwKKdvfUeWJk+0Eou0bfgb3XC2FG4zeuakt6bbvLrQFAsX8eTyTNSsXBa
         +J64U87N5DMRCY/KF0BIsgUxBrl6x/+wpcfqnOqylftsufCZ6/5tkedjwUfQWxySWmo5
         ex3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970304; x=1798575104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        b=wqiH2EY8Hc1FPFfD3SgabF5gneb36t9Xb0D2WYzx5lTlxvJgM4EmdRzHbGIE78gdBZ
         mIcCqbPURMxmlCvg478EiuweJuJxLHnzzpTwRRf6mtpjGiFnxrREl1NfzYkUKZxgkSrd
         vUEgpJNDblH7yUGUVHbaUQVQruS8VfSoD2XQdhH3q98/v1+v42VLDsXLTft3nmX0D/7p
         hvbEKRcqIUSpD14fy7DjsClS3NFv6mNEyyjI+gCOM84eA4YuGb78vouY9P9jMpo0IWle
         YndwU9oDqx9tb0DlNThlKVIJj22jDckXhFzwh8oempPzL+u4e6yb4Chldjb0ozf6oIBU
         6pBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970304; x=1798575104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qr1AjT/W+QDdKZKgRFoS0a5F3uufhOXyU/d7jrcAWIs=;
        b=h/nrYLwmViXpafL8RpFYaeH7TsreBTZt6aZGodMYAq7SCDdA1xTy16jjAnpEBawVxT
         pUwmDma//Aha0vPupK2NNOpiSKYBflJkxFQKz4lmllCHGgExTPL24J9h18pwajtanlw3
         JTKaLdb3sBA+KGOTj81urUjdnGd+9jUd52ul2VQw4wj9PqRSJ/smyZQfTcByATPmXlQf
         s4X4IEWaxHOqW2ow9Q62Kj/0u+1QUBQ73+wNFkWJUQtvz33UMBC9uOjvtelWTF4XVaC3
         SkiO4/J77Ivt/ZrePALKH0/7BZE7ZD1pxDAU1H0QfShfL+GjKg/TaQk1EI0q85TODDMh
         dJkQ==
X-Forwarded-Encrypted: i=1; AL+hErF1TK3123JBfR8+o7sNvUgbxnHtE67Tk+O4Ye9lCB00FcJt+Xc5RggnPq96N9DtXtQKGLrWnuJJF7Pqw4U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1HDKJoOXwQQHeyYbBzCBH6R9xyEm/Zl0s3fN3aD81vdruPO/p
	PAiZQ5UKWAdc0tvQVpAMJ5NDXStXnnJCO2Tukw5NJdFOWtlxrXr+3BGc/x5HWsz39BpzXjLDWhl
	H9XpUdoJB9EGkVt0yusnnxK9Tu4IsERg=
X-Gm-Gg: AZFdTZexHaRrmqySlGZI9LB27gKV28anzrQ7XF+ANeZ4ZqcyQ3/9p4PtXfGptN089Yv
	hrUv+jn7v5knzsbnsyH4BZLJnxSwCmHIYY9z8uD8UphqJSS/5A/IJT4w4J5K1ZPcgHPVy3ipMwS
	hOTXC+21XfyAz6LnJzAaE+luLusaSNyhWr9kXUmONw/E6y+7Oub+Who1haDScuUJl8SD52FOC90
	erNKEv1eB5bS0O4zBmphm1v5ktAUtTpx/hUQqzQcoHmdpLLK2SKqe7HFuTx8h+2WSNHkGi+stEc
	CQUbZF4UQnWfcKsPejpMv+/NkBmq49KnxIfQg7as0R9OmYkMA7KpHnMyzDD8iFDK2X8mTDBOD+6
	jIxvaY5YhbSggFcZCkA4Df/8+RWUjrq4xKEqMFLrkyJchNADiVPy1bT2T5g==
X-Received: by 2002:a05:651c:211c:b0:3c3:a938:164d with SMTP id
 38308e7fff4ca-3c3a938172bmr17971fa.1.1797970303993; Tue, 22 Dec 2026 12:11:43
 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221064238.7333-1-kanchanapsridhar2026@gmail.com> <ayq3lrKLGJKSF6eq@google.com>
In-Reply-To: <ayq3lrKLGJKSF6eq@google.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 12:11:29 -0800
X-Gm-Features: Aa3M54qiVZ4IbWCZt1MZjLVOHcdkFR1eobqzPO7ESPuUbFBy4R1-wd_qPxYWvzs
Message-ID: <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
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

On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> >
> > v8: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> [..]
>
> > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high=3D=
 7G, tmpfs:
> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D
> >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Kernel build            mm-unstable    v8 zswap compress        Gain
> >  allmodconfig, -j 94      12-17-2026         batching             v8
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  real_s                       792.40             786.93         -0.69%
> >  user_s                    45,218.93          45,223.00         +0.01%
> >  sys_s                     19,609.18          19,056.00         -2.82%
> >  zswpout                 308,609,490        302,862,583         -1.86%
> >  zswpin                  149,674,096        146,199,176         -2.32%
> >  pgmajfault              147,704,752        144,205,190         -2.37%
> >  zswpwb                            0                  0
> >  m32_zswpout                 770,122            779,214         +1.18%
> >  m64_zswpout                 527,230            532,531         +1.01%
> >  m128_zswpout                567,832            577,849         +1.76%
> >  m2048_zswpout               238,916            233,277         -2.36%
> >  mthp_swpout_fb                    0                  0
> >  mthp_zswp_pct                50.26%             50.41%
> >  high_events               1,509,536          1,476,912         -2.16%
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >  Kernel build, 94 processes: vmstats & zswap stats:
> >
> >                                mm-unstable      v8 zswap compress
> >                                 12-17-2026               batching
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
> >  pswpin                                  0                      0
> >  pswpout                                 0                      0
> >  zswpin                        149,674,096            146,199,176
> >  zswpout                       308,609,490            302,862,583
> >  zswpwb                                  0                      0
> >  pgmajfault                    147,836,759            144,337,101
> >  32kB-alloc                      3,132,638              3,131,813
> >  32kB-zswpout                      770,122                779,214
> >  32kB-swpout                             0                      0
> >  32kB-swpout-fallback                    0                      0
> >  64kB-alloc                      2,908,235              2,909,640
> >  64kB-zswpout                      527,230                532,531
> >  64kB-swpout                             0                      0
> >  64kB-swpout-fallback                    0                      0
> >  128kB-alloc                     2,581,200              2,581,140
> >  128kB-zswpout                     567,832                577,849
> >  128kB-swpout                            0                      0
> >  128kB-swpout-fallback                   0                      0
> >  2048kB-alloc                    1,564,567              1,564,578
> >  2048kB-zswpout                    238,916                233,277
> >  2048kB-swpout                           0                      0
> >  2048kB-swpout-fallback                  0                      0
> >  zswap_pool_total_size                   0                      0
> >  zswap_pool_limit_hit                    0                      0
> >  zswap_written_back_pages                0                      0
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D
>
> I had my LLM try to reproduce these results and do a deep dive on the
> source of improvements, please see the report below, which makes sense
> to me and is inline with what I have been saying.
>
> TL;DR: Most kernel build improvement (which is minor, but still an
> improvement) comes from patch 2, and there are minor improvements from
> patch 4 that are observable via perf, but do not really move the needle
> on kernel builds.
>
> Please send patches 1-4 (and address prior feedback on them) and drop
> the rest, otherwise my NAK stands. I don't plan to spend more time
> discussing, reviewing or testing this series until that happens. I asked
> for this too many times at this point.
>
> LLM report:
>
> I tried to reproduce the v8 kernel build results on Sapphire Rapids
> (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=3D7G=
,
> ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
>
> 1) Base vs full series (means across 8 runs each, with CoV%):
>
> metric        base (CoV)        full (CoV)       delta
> --------------------------------------------------------
> real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
>

Hi Yosry,

Thanks for sharing this. A quick observation: there is a significant
slowdown in base metrics, as compared to what I see. Are you fixing
the CPU frequency, if so, can you share the frequency at which the
cores are running?

My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,609.=
18s
Your kernel build results (base): real 1372.3s (-73.18%) / user
51440.6s (-13.76%) / sys 29278.8s (-49.31%)

Thanks,
Kanchana

> I couldn't reproduce the wall-time, swap-volume, or page-fault
> improvements from the cover letter, likely due to run-to-run
> variance: even consecutive runs of the same baseline kernel varied
> by up to 5% in zswpout, 10% in zswpin, and 12% in real time. Since
> raw sys time tracks swap volume closely (~1,600s swing across runs),
> a ~2% drop in swap/fault counters also accounts for most of the
> cover letter's -2.82% raw sys time delta.
>
> However, adjusting sys time for total zswap pages (zswpout + zswpin,
> accounting for the fixed non-zswap sys time of the build) does show
> a ~1.6% (~470s) sys time reduction on full vs base.
>
> 2) Patch-by-patch bisection:
>
> Bisecting across the series shows that the entire ~1.6% reduction
> already appears at patch 2 (storing nid in zswap_entry and switching
> to node-agnostic kmem_cache_alloc()), with patches 3-10 adding no
> further measurable improvement on ZSTD (all values are means):
>
> kernel     n   real(s)   sys(s)   zswpout  zswpin  s/Mpg*  adj sys**
> ---------------------------------------------------------------------
> base       8   1372.3   29278.8   374.1M   172.9M  53.54      --
> patch 2    4   1409.6   29163.8   377.4M   177.7M  52.53    -1.65%
> patch 3    4   1397.8   28517.5   368.4M   169.1M  53.06    -1.14%
> patch 4    4   1426.6   28427.7   368.5M   169.9M  52.81    -1.58%
> patch 5    4   1412.6   28935.9   374.7M   174.6M  52.68    -1.52%
> full       8   1390.8   29147.9   377.1M   177.4M  52.57    -1.60%
>
> *  sys seconds per million zswap pages (zswpout + zswpin).
> ** sys time delta vs base at equal (zswpout + zswpin) volume.
>
> In particular, full vs patch 2 is +0.05% (+15s, well within noise).
> So on ZSTD, the batching framework and compression batching patches
> (patches 3-10) do not show a measurable kernel build win over
> patch 2 alone.
>
> Profiling zswap_store() with perf explains why: zstd_compress()
> accounts for ~94% of zswap_store(), leaving only ~6% for everything
> else. Patch 4 does cut list_lru_add() and zswap_stored_pages
> overhead inside that remaining ~6% (shrinking total non-ZSTD work
> in zswap_store() by ~20%), which could matter more with faster
> compressors (e.g. LZ4 or hardware accelerators), but with ZSTD it
> is too small to move end-to-end kernel build time.

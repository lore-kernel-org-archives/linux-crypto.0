Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797970520;
	b=mpf3Xo9dLZqOEG6uGMpX+Kj0NWjm8qQ7bs14NtNVp8MEdBgOkzxFEQc5aO12RkqFSLXI
	 V9JtScgyn6XguRotNWsE0ML6GE4kaFiiajkhQ+rPLKJNPYw3f5BK+9I8uz7bBBtrB3Ta3
	 nnR3n8PPumaPT91octB/iK5BVlj5B9sKSZ+f0pnA1W7T2yQgQbPS0A2i6SwcG2NF836bk
	 w5PsfzWeU+5H89QIK4G2/dFVI8lR7iyRqk5GeKdzU7+mytPI1bE8U1T3leY3UVvMyPBHR
	 PfY1iZW+UDHLYSwixSRFUf8nHypYyYytTzFLwmQrbIzGDqy11tr2TS/l/sjuyW1dZFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
	b=gG+cK5L/tWZQMN0FKj8ea7Jv860KHtzAz5GSblg/qq602a1R0tatDSfkbHh469uneZyZ
	 eVEwWeqZFJkTWij0O7bJF2tZV0jcHtNlmmXcHlP6i9707Y98a4+8bqxc9JGpcuEpgcKrR
	 4rXZZ62VuQMywhoVXeA2h4x9aY+AiegsSgVVlMqEOb1xSWPqvcD59huwU3elCwv/hLtWw
	 yhx5f5QakXHGwb1MinSvnlNtuibXqyxNYTbS8R1UXSKDQGJpYmiVJu7Q9k3S0Ys0qs2AW
	 QE884PIt0A++0jzwI8TUMsVDV4L3K/m0PMQFKct8hc2HXnCakJp/D+zL8l0zFxM+waw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKdQp0tU;
	arc=fail smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24E5606A336
	for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 20:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24E5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hKdQp0tU
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso883755e87.3
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 12:15:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797970518; cv=none;
        d=google.com; s=arc-20260327;
        b=S0r8SXBhpxmSzxb2Y2ccCXqw9dKGYgidBvqEGpCNMU4PEzUMXIWkvFet8pU5fm32zP
         RlGPSfTcT8do/05n6yA0hGX+6OpFI5a5wpJtCnp19uRlWI4iJOG3ZSJOl8NhxR9weLr3
         QthxmJJva7IwRJlFDJfmMHYDX+Rn2Xy/MQdQ6Do+agR1DRiRyLunObVKZDK892oeWurM
         Grnruo++d716czXfJNOu7h5wcSS3HJcrSug9LjqSzuQUGUov+VwZOZA0wG3NQJGGa58O
         iNB0rtanVVMqrtAoynP6HHpYxVqF/RGhdzGgg/ZFfaIQPfJ13UdBh6IxnbPXvDdeqnsC
         Uj4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        fh=mjq0LPKAZtZ+88xAuBhBtTOZ0jZLX2G21G0CYlt2Krc=;
        b=RlpKCeL0xUBI5QGO3rl8cp3sKnwsCy514HqJKhiMzr+CPGYH8lKjeWbVGGGWmUYPbn
         LhTIsBCNnB6W++p+JUVClp/bpcRQqa1qEWuQASoZeH6VpFb0zhla4H034oPgfpphDF0y
         KIPqV1aLEJmBQQoxCx23dogOfqPlsw9u7x02Vk6scZBZtczmZmAIF5X8Y6KThB7OqzG6
         vAhQWjNl499owUsVzoDdLqu5JRy/IOU9JZFMeEDioUpnnQXp2kXk20blKDzQdvZa5uru
         NkfYOmB63ae3vqZAw0pztHH+L5Nq/3x2Sh5DIJWQ3XUlZi11vR6+RD05NcV5lYUWTLWe
         lUBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970518; x=1798575318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        b=hKdQp0tUfzhw9QIcuu37XbOjcHRWzX6mwPzBf1muO/MfDa9/hPfKY/3HttVr0NkKQe
         hv0KHcbM/B8920xti4osYatO+SPkGNsChaGxhIAOk0eACNZjN8hSunU7E47jXJLDhbH3
         RlVw1GuvhoVagmNTAhmE+e8CMqDNhyM/WBB7gd+tgANWU4n/G1Ry9lZyt7ybIbSTAf41
         pXZRX2W56Cso7YamTtNS7eec/HoMNQrSXOePpUN+DMlaqrorE0SzYAtCvmWrL8HggJ5l
         JQYW3Ns1R8FFJ05d23SOC2uacxj8n9TBTi9aOIQjeySWHfRT2s2aa5ReBrzRqB/leN38
         9zXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970518; x=1798575318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BYKZBbRKAVOTm/Dcyn8TgUgb00xYmCWDberiJxtOsKQ=;
        b=xVa7arx7IbZdgAtPdN8hn5N7FGBIiuhrCVSgL+LBNDCijMfv0+JkvlGT6BteZdxgVx
         7/apmkkEBkeBhMF/KmgU1Nc4AzYChSSiC5TvQM1m5DPeF9LFqbuiUSFw1TEgVb7lqPYL
         SEtQcQz2Mc9MEuv1aMBOIP2M+DMn4AlHJtFNUKDSeNbHt0MIoSquhoeGU7qxvZyLbCYn
         /ZECjDiH01Sjk0xSfXHVqtvAwNjnQp+pJLTgQ4T8Uw1Xt8OayjRiitunm5NAPVcLTNuS
         iIYc2fm1XG/tFgQ6IadZZBgeXrIhRS1vYzg8RIJvsK8rKRU1y4uk5A2yddoZnp7szecg
         CPdw==
X-Forwarded-Encrypted: i=1; AL+hErEm6+qW4WqFRCUkyPTu0riqtEbhcY+3Ag1RtmJl+FoVLGE8dD0r3ZH9yZL6dTfC+nuGB2JrPtM98U7IkKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhH3yxEghwpQKZIMLd8XGDT4Fa+7ZPL2gXj8XMhSFHS6aqUFql
	AYLzEbialC7BYqMZzttIjNbx/hIaKrl2yMno33zcTSDRtnHV//rDlWmInKGLXnj0AazMOMRdp3M
	RRYasa3+952XShwAS2Kwni5ZduasxyJk=
X-Gm-Gg: AZFdTZeevHppKsyt1r4GKVJY8FfcfQxuu5ZIOsxcuQE8iD88CgL0vOHtrDagQmjSLju
	w8gIyGaYa9HOaUg+6gPIoWypvMB+nEusJLjre/g0NAqDKI+GrXi+i7dSrjJdc4GoAc/6VFZP6vT
	kuzaj68gydzgbjnsMq1hBai/IdT/AV3FekdzLcxNzMOY6yzHzgbI0fRSMWWQLj7jjW0aylKXH/M
	aUb0mYt5QiewJjSBNzcEjzgme+oP7WHj0FnFEsQ6GMORW08XyXIgdJ6iTPm/lPr4MNzQ7dVthgY
	LLj10+svPXG4kcd11vYGVocvcck32iXrv6i0Yd5BQlr/fBaluCn/afuTYoT3DTpofCrMCKic8vh
	gwoRe5WzGm6XmZyavjAhvBdsnfqftKc1yCuu912vRs20pEP+NKGSuaH9lwg==
X-Received: by 2002:a05:6512:3042:b0:5c3:a80f:ba1a with SMTP id
 2adb3069b0e04-5c5a3d00d2cmr813947e87.23.1797970517463; Tue, 22 Dec 2026
 12:15:17 -0800 (PST)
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
In-Reply-To: <CACpmpofnM+VO8U6XbusUmezbbW7hi4Qz1TQnmTGPMbu1OTpRrw@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Tue, 22 Dec 2026 12:15:04 -0800
X-Gm-Features: Aa3M54pAd4leXmIOD5sT4FHAyTQgs7mu1BosiTpBcHxw0nJVF6nDsAbwvh9xavA
Message-ID: <CACpmpof3GSNBFZm03wOGsPh16cspDrTmqq1tt0XNgiC+Cf-EAA@mail.gmail.com>
Subject: Re: [PATCH v8 00/10] Batched zswap_store() framework with compression batching
To: Yosry Ahmed <yosry@kernel.org>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, baohua@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 12:11=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 22, 2026 at 9:53=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wr=
ote:
> >
> > On Sun, Dec 20, 2026 at 10:42:28PM -0800, Kanchana P. Sridhar wrote:
> > >
> > > v8: Batched zswap_store() framework with compression batching
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > [..]
> >
> > > (B) Kernel build benchmark, ZSTD, on 94 CPUs with cgroup memory.high=
=3D 7G, tmpfs:
> > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D
> > >     32kB, 64kB, 128kB, 2048kB mTHP sizes enabled:
> > >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >  Kernel build            mm-unstable    v8 zswap compress        Gain
> > >  allmodconfig, -j 94      12-17-2026         batching             v8
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >  real_s                       792.40             786.93         -0.69=
%
> > >  user_s                    45,218.93          45,223.00         +0.01=
%
> > >  sys_s                     19,609.18          19,056.00         -2.82=
%
> > >  zswpout                 308,609,490        302,862,583         -1.86=
%
> > >  zswpin                  149,674,096        146,199,176         -2.32=
%
> > >  pgmajfault              147,704,752        144,205,190         -2.37=
%
> > >  zswpwb                            0                  0
> > >  m32_zswpout                 770,122            779,214         +1.18=
%
> > >  m64_zswpout                 527,230            532,531         +1.01=
%
> > >  m128_zswpout                567,832            577,849         +1.76=
%
> > >  m2048_zswpout               238,916            233,277         -2.36=
%
> > >  mthp_swpout_fb                    0                  0
> > >  mthp_zswp_pct                50.26%             50.41%
> > >  high_events               1,509,536          1,476,912         -2.16=
%
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > >
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >  Kernel build, 94 processes: vmstats & zswap stats:
> > >
> > >                                mm-unstable      v8 zswap compress
> > >                                 12-17-2026               batching
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> > >  pswpin                                  0                      0
> > >  pswpout                                 0                      0
> > >  zswpin                        149,674,096            146,199,176
> > >  zswpout                       308,609,490            302,862,583
> > >  zswpwb                                  0                      0
> > >  pgmajfault                    147,836,759            144,337,101
> > >  32kB-alloc                      3,132,638              3,131,813
> > >  32kB-zswpout                      770,122                779,214
> > >  32kB-swpout                             0                      0
> > >  32kB-swpout-fallback                    0                      0
> > >  64kB-alloc                      2,908,235              2,909,640
> > >  64kB-zswpout                      527,230                532,531
> > >  64kB-swpout                             0                      0
> > >  64kB-swpout-fallback                    0                      0
> > >  128kB-alloc                     2,581,200              2,581,140
> > >  128kB-zswpout                     567,832                577,849
> > >  128kB-swpout                            0                      0
> > >  128kB-swpout-fallback                   0                      0
> > >  2048kB-alloc                    1,564,567              1,564,578
> > >  2048kB-zswpout                    238,916                233,277
> > >  2048kB-swpout                           0                      0
> > >  2048kB-swpout-fallback                  0                      0
> > >  zswap_pool_total_size                   0                      0
> > >  zswap_pool_limit_hit                    0                      0
> > >  zswap_written_back_pages                0                      0
> > >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D
> >
> > I had my LLM try to reproduce these results and do a deep dive on the
> > source of improvements, please see the report below, which makes sense
> > to me and is inline with what I have been saying.
> >
> > TL;DR: Most kernel build improvement (which is minor, but still an
> > improvement) comes from patch 2, and there are minor improvements from
> > patch 4 that are observable via perf, but do not really move the needle
> > on kernel builds.
> >
> > Please send patches 1-4 (and address prior feedback on them) and drop
> > the rest, otherwise my NAK stands. I don't plan to spend more time
> > discussing, reviewing or testing this series until that happens. I aske=
d
> > for this too many times at this point.
> >
> > LLM report:
> >
> > I tried to reproduce the v8 kernel build results on Sapphire Rapids
> > (pinned to 96 CPUs on one NUMA node), matching the setup in the cover
> > letter (linux-7.4-rc6 allmodconfig, make -j 94 on tmpfs, memory.high=3D=
7G,
> > ZSTD, shrinker disabled, mTHP 32/64/128/2048kB).
> >
> > 1) Base vs full series (means across 8 runs each, with CoV%):
> >
> > metric        base (CoV)        full (CoV)       delta
> > --------------------------------------------------------
> > real (s)      1372.3 (6.1%)     1390.8 (1.6%)    +1.35%
> > user (s)     51440.6 (0.1%)    51468.1 (0.1%)    +0.05%
> > sys (s)      29278.8 (2.0%)    29147.9 (2.3%)    -0.45%
> > zswpout       374.1M (1.9%)     377.1M (1.8%)    +0.80%
> > zswpin        172.9M (3.7%)     177.4M (3.9%)    +2.61%
> > pgmajfault    174.1M (3.9%)     178.8M (3.8%)    +2.71%
> > high events    2.00M (6.9%)      2.06M (2.4%)    +3.44%
> >
>
> Hi Yosry,
>
> Thanks for sharing this. A quick observation: there is a significant
> slowdown in base metrics, as compared to what I see. Are you fixing
> the CPU frequency, if so, can you share the frequency at which the
> cores are running?
>
> My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,60=
9.18s
> Your kernel build results (base): real 1372.3s (-73.18%) / user
> 51440.6s (-13.76%) / sys 29278.8s (-49.31%)

Correction per change % convention:

My kernel build results (base): real 792.4s / user 45,218.93s / sys 19,609.=
18s
Your kernel build results (base): real 1372.3s (+73.18%) / user
51440.6s (+13.76%) / sys 29278.8s (+49.31%)

>
> Thanks,
> Kanchana
>
> > I couldn't reproduce the wall-time, swap-volume, or page-fault
> > improvements from the cover letter, likely due to run-to-run
> > variance: even consecutive runs of the same baseline kernel varied
> > by up to 5% in zswpout, 10% in zswpin, and 12% in real time. Since
> > raw sys time tracks swap volume closely (~1,600s swing across runs),
> > a ~2% drop in swap/fault counters also accounts for most of the
> > cover letter's -2.82% raw sys time delta.
> >
> > However, adjusting sys time for total zswap pages (zswpout + zswpin,
> > accounting for the fixed non-zswap sys time of the build) does show
> > a ~1.6% (~470s) sys time reduction on full vs base.
> >
> > 2) Patch-by-patch bisection:
> >
> > Bisecting across the series shows that the entire ~1.6% reduction
> > already appears at patch 2 (storing nid in zswap_entry and switching
> > to node-agnostic kmem_cache_alloc()), with patches 3-10 adding no
> > further measurable improvement on ZSTD (all values are means):
> >
> > kernel     n   real(s)   sys(s)   zswpout  zswpin  s/Mpg*  adj sys**
> > ---------------------------------------------------------------------
> > base       8   1372.3   29278.8   374.1M   172.9M  53.54      --
> > patch 2    4   1409.6   29163.8   377.4M   177.7M  52.53    -1.65%
> > patch 3    4   1397.8   28517.5   368.4M   169.1M  53.06    -1.14%
> > patch 4    4   1426.6   28427.7   368.5M   169.9M  52.81    -1.58%
> > patch 5    4   1412.6   28935.9   374.7M   174.6M  52.68    -1.52%
> > full       8   1390.8   29147.9   377.1M   177.4M  52.57    -1.60%
> >
> > *  sys seconds per million zswap pages (zswpout + zswpin).
> > ** sys time delta vs base at equal (zswpout + zswpin) volume.
> >
> > In particular, full vs patch 2 is +0.05% (+15s, well within noise).
> > So on ZSTD, the batching framework and compression batching patches
> > (patches 3-10) do not show a measurable kernel build win over
> > patch 2 alone.
> >
> > Profiling zswap_store() with perf explains why: zstd_compress()
> > accounts for ~94% of zswap_store(), leaving only ~6% for everything
> > else. Patch 4 does cut list_lru_add() and zswap_stored_pages
> > overhead inside that remaining ~6% (shrinking total non-ZSTD work
> > in zswap_store() by ~20%), which could matter more with faster
> > compressors (e.g. LZ4 or hardware accelerators), but with ZSTD it
> > is too small to move end-to-end kernel build time.

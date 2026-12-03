Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796305763;
	b=t242a+/eoovUGVNsoT8xU64Sh7tUO4TZAZVOQAdjpJYv3CVR6DTFxQ83IB39C1PXNv+s
	 AiLwqoLC/vSwEfxv1UARB5m5JAfeLMv1fek2FtCixPi4R8oDJIUxeEypfx+FhI6zVYTtW
	 nWcDlTHFC7AtsJ677oxkddGf71KHCv/F7pPdnA/YNBgSXY2tUQ+yMjl74YJCHX4P4zxUI
	 lZMULVJG0pgBGbIeHbcNi3r2GmoPMZEvB5yRKTFnQfOjWrw431TLPeYGJGss5QEqMbt6J
	 zl1Rx3rrOdG2BbpeR83tttCA7ZDf4l0hbuXTHaMIu1YS7BVuizF5Tz0rSsdY/7GxoVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
	b=TSaTJQh6BkWvcpkOFR/jpsayeLh6KttfBv3Ntg+RQFPeyXGz/mZd/XyA2vYY9PaQ4d9n
	 yqQp8yE05vodgy6yOnmfjqIy3ekFOaDe+jlv/GTtkqC0A2vdHNdkbe+/GxPJnQIXQXhlS
	 OXzTYbeEZ4ilswJb2+ezOV5OoTIqxhwOwGpoGXA+fdXAJ2Q9jXAS8WzarOdUu3GpFujun
	 a3ZKrOq+8IuqMi2qebLzatBSArDEW66HefvnQ3UI8uoB/cFtOe9CDjkJy6a5ETAyLt7Xs
	 +UygqkDe6SR+vXLPZgPK7nHOZ17bHCcWV/VeH6GSEHumDNHHqtLlQAV5hcthKvtMSeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0B0606A333
	for <linux-crypto@vger.kernel.org>; Thu,  3 Dec 2026 13:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0B0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXTUboom
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c71feeeaso12504755eec.0
        for <linux-crypto@vger.kernel.org>; Thu, 03 Dec 2026 05:49:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796305762; cv=none;
        d=google.com; s=arc-20260327;
        b=tAmKXOQmzF0klJ4e4su4VOUhuhfiJLeaTzwyfgn3PsuI0CJlP595INihNkI4JNASPB
         yKmASLP+2pD3jisERHJFQa2MiwutJ5mo/Yu6VZyz3vEBB10fNgG0+AEmbHHfhTFRtowL
         sF3KsJBEMXG2eABIST5MKnIiPusQ8gr74bx6AUo57G40JWlvVyzEy9E2k22P0yTBtyZy
         eOQFRSwdXZcZHn7WsWG+BN/iqO6QOPnYKgNTeAaSsr7oTLvWWIXIWu7cANntgoxAXOYH
         FJwRwicQlqPijZJI7a/qi+T1oHsHWAAEn6PceFl9UhYhbh3fUC0zvq166yRdZYkX1dy+
         c9+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        fh=/cN+GWHCwxflI39mTPbBlQKdOv1eU8hjsO6t2IvvsnM=;
        b=CitmpfewGA2M8sxipvTLO30XWx+A3Y3CodHTVgfntQUqPB17T/9TFi8pRlAFckpJl2
         KgWpXMG4Ya4MY+2lKAGaYELvSuGyYsAlgmFwe5KLJmieKGhFYAV7GrmDsf64HYR7EE6f
         EulnlNhSplbdvYSkNX8+ZWjCsz6P+2ayi6UyF3M8Hz1WqnZm/NL3nb4kB8GBnMUh+ah7
         x57+IZxyRm3rfQwkQL99JUJp02lqh2TvUXTJkdXjRt4imyI2GdFItseFNyRtuER3dFpe
         5UelfDqc6Bvc0Tc+2r8OJudB18bR3J8v/JubApUhYqu917yTjxFyB8hWROhLWWe+XDjR
         N1PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305762; x=1796910562; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=EXTUboomZktu1wLefQH3ppFkQl3ePAfIPg6V4kvngqb5QMJc/KWU8vhQ2u8Cnavcaa
         OTE5ppP39sShe80GgG9BZFg4ziidLreSQuwiEliZGhY5S9wz8XIcKR/ARWN1JYvyfKNG
         1gxt627WK5pj9tK1aHCjMdzgUX8Exr5NDO1Wx1dpmDh9MxGlRZN4EUDoB001GdeQnZMY
         EVzYwUB1RTJi6pkTDdyffqG9QHFIZiqLehj3nNv3IHpiiDCJ9noZer3bDYoeQtVPwvOb
         HxbBvHqtwVraYxwMihJZiGyT7YB5nk0CU0T2uJ1We2AeGBDQqg/drGb6wXXWcRD3e1+f
         lA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305762; x=1796910562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wmlLTbruoo/Vx35xZfztaOw/o7bIqcO8IW6BslhSq6U=;
        b=Rz4BnDMsvMHklX7qGcjkD9hYb93IcB5+pfqy4Q+FpD0Q0373a2ZAIiUsTqHdjekJNJ
         YpRhvA9i8uF4WFyfrvRU65rjpMakp6WbZcW3MzVkyAGh7jlfcnTptH2RWsg2I9oIMlaV
         YnIynh6/FPHdVRQFpoHQ5XBv98ZWO1fLa6eQ0x0CZh2xnByGMB1pD4DEdKzQGEN+JgqR
         9oXRY4R2PHGpy45H0f1GtW5Tc6f+grlK6q9MdYSY5OZYCRzZWUyuIPeICXeeSrQKn1Ki
         VsDvLfnSyP7Bg49ZJB9j5+uC5nM+TqFAwRfulzoah/HdDC4DS7FJ+PcKZhc6PGsxdGxt
         nRhw==
X-Forwarded-Encrypted: i=1; AL+hErGnYjtYwRzFP4bAzmjaHoDekVS6HrnBckEdrsu9KujMal1OmRJJ114JDBQIFWmUGNg9wK3bFWlwTS8tRlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vBYzoQDv2e9i/vyUkOIvG9aLiOlKy7Qehc98epuZMITWAtmhW
	CXP0+8qGXUDO7KDWFifEfYeTAm3xi5qCAx9A4Xf3yVeRyq2a3Abmh5yU1zQyylOAeGxxmjWkMyq
	/laN54b2OQTIqwh3tK8T/9sBnQzJQM2g=
X-Gm-Gg: AZFdTZfMNgnDZ1+xLipKxU1CdVI23ZU2d99PordIPj/fFAOx2BE3vSeB0quuhwNEisX
	B76ZW3AFG7Cz6k7bF3fHumszxfVodyVFSWWupY5tzC8DOrJbHW4Y0Dd1JeM3hD6ACzXpW8PAV1I
	3H1LdG4pE/9bHoyEpwCgwzsJH8FCi0OWbpKzJwnFbKKkV5zHGlhBwceS6txzl7nT01dEZx8+KL9
	vLjoX0q1yfzeerIHvu0skCm4MUwoQTkj1CncrJphfaDTdVIr40VGAbxPPtzx9M00GGBmHuINNL8
	JGbTisKGOSJKZu1tQ4ChE8gwvfXhQh2BpSDiYQAf+pZhACOgV9DTSvP7C+Dxu+l2X3J1sasMl1O
	hQiiEcLuUxSUXEsw8HpYP5th/ll34d6iNYh08yfOHORqZvGDQjfzGphiENTFA8EZ830nazjnj3l
	BMTjFykz+ES7IGng==
X-Received: by 2002:a05:7301:240a:b0:386:de41:be4e with SMTP id
 5a478bee46e88-386de41bf8fmr23639305eec.27.1796305761941; Thu, 03 Dec 2026
 05:49:21 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
 <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
 <axEJzXaPNmEYtgSG@stanley.mountain> <20261203064437.GA69004@sol> <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
In-Reply-To: <dc14dcfbd1a0ff17aabc36593276341fe78e3cf4.camel@us.ibm.com>
From: Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Date: Thu, 3 Dec 2026 15:49:09 +0200
X-Gm-Features: Aa3M54o4OqgOgeukuVjKz1uw-JVxbKlloQTi1JEQdP-dxa8Ms8tAyI2i2LvbP6Y
Message-ID: <CACE9dm8jofM_ciQF7hyjkEBh_JECQCGVWMiNhWKGsUphsM73_Q@mail.gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
To: Mimi Zohar <zohar@us.ibm.com>
Cc: Eric Biggers <ebiggers@kernel.org>, Dan Carpenter <dan@pereq.eu>, 
	Andrew Morton <akpm@linux-foundation.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Nicolai Stange <nicstange@gmail.com>, Karthik Bhargavan <karthik@pereq.eu>, 
	=?UTF-8?Q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, 
	"linux-crypto@vger.kernel.org" <linux-crypto@vger.kernel.org>, 
	"linux-integrity@vger.kernel.org" <linux-integrity@vger.kernel.org>, Roberto Sassu <roberto.sassu@huawei.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 3 Dec 2026 at 14:09, Mimi Zohar <zohar@us.ibm.com> wrote:
>
> On Wed, 2026-12-02 at 22:44 -0800, Eric Biggers wrote:
> > [ +Cc linux-crypto@vger.kernel.org and linux-integrity@vger.kernel.org ]
> >
> > On Thu, Dec 03, 2026 at 09:18:53AM +0300, Dan Carpenter wrote:
> > > On Wed, Dec 02, 2026 at 12:57:16PM -0800, Andrew Morton wrote:
> > > > On Wed, 02 Dec 2026 15:20:27 +0300 Dan Carpenter <dan@pereq.eu> wrote:
> > > >
> > > > > Pereq is doing formal verification work.  These are some bugs we found.
> > > > >
> > > > > * Dereferencing an error pointer on the error path
> > > > > * Not implementing the RFC correctly
> > > > > * Allowing garbage bytes after a signature
> > > > >
> > > > > Fixing the last two bugs is just about correctness and they don't
> > > > > actually affect real life.
> > > > >
> > > > >  lib/digsig.c | 11 +++++++++++
> > > >
> > > > Thanks.
> > > >
> > > > hp2:/usr/src/mm> scripts/get_maintainer.pl -f lib/digsig.c
> > > > Andrew Morton <akpm@linux-foundation.org> (maintainer:LIBRARY CODE)
> > > > linux-kernel@vger.kernel.org (open list:LIBRARY CODE)
> > > > LIBRARY CODE status: Supported
> > > > hp2:/usr/src/mm>
> > > >
> > > > Someone please change this!!
> > >
> > > Someone needs to summon Greg.  Say his name three times.  :P
> > >
> > > Realistically, it's probably going to fall to Mimi or maybe we could put
> > > it under crypto?
> > >
> > > regards,
> > > dan carpenter
> >
> > lib/crypto/ is for standalone cryptographic algorithm implementations.
> >
> > lib/digsig.c is a high-level keyring consumer (using the keyrings
> > subsystem, which lib/crypto/ has no dependency on) that implements
> > support for the IMA/EVM-specific obsolete v1 IMA/EVM signature format,
> > hardcodes SHA-1 hashing, and uses a bespoke implementation of RSA PKCS#1
> > v1.5 on top of the MPI library.  Only that last part is a cryptographic
> > algorithm implementation (of an obsolete algorithm, of course).
> >
> > I think it should be moved to be alongside its only caller in
> > security/integrity/ and renamed to digsig_v1.c.  That would make it be
> > owned by "INTEGRITY MEASUREMENT ARCHITECTURE" in MAINTAINERS.  Likewise,
> > include/linux/digsig.h should be a local header in security/integrity/.
> > Documentation/security/digsig.rst should just be deleted, I think.
> >
> > Mimi, Roberto, Dmitry: does that sound good to you?
> >

Hi,

Sounds like a good plan to remove it...

- Dmitry

> > Note: at some point I'd like to fix the kernel's RSA code, in which case
> > digsig_v1.c would have something better to call than the MPI library.
> > But security/integrity/ is still the right place for this file.
> >
>
> Thanks, Dan, Eric.
>
> Eric, that sounds fine. At some point, the original IMA v1 signature format
> should be deprecated and removed. It played an important role at the time, but
> was replaced relatively quickly with sigv2 to support other hash algorithms.
>
> Would you be willing to review Dan's fixes?
>
> Mimi

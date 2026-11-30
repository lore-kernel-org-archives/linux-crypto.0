Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795998153;
	b=KqMHvNRqUq1zp6rLULwi40ZMS4Tja3hGtKyH4ageyVcMxGlrp7BJWYdcopKuuW5P2KKm
	 +tiDBKh506RlSKuL7Sfspb7x18P/CB1NPuv32EPLRQWUrVTrh2IPhywjrrVcHziMGFyoT
	 IBg5oap0rChVW4j617oH86BJ84Ce8mGuUdbK6kH9Ltt9SMhtQEcHUJxYDNzf/DvMPckgR
	 DlYuRFj37orLoW+e/ZamE9HJUZIgmWISGGDNbJ6qTqr2u8yN0b+Nx2NuwOeVeAo0pz3SU
	 foGMHYwwZ5UG96n9iTlP7cUqFjMN56AZI0r+lHovdNcoKqYBKXc7ZfPALaleYuYF6CA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
	b=RnM4oexu8KxR0qCbddwR1QhNhbq74jJRU1VZQN/j17AUFKLVHQIPlMB69nrdvAbPA/u0
	 fOaxIsG63mHaHeKG6+n0zgO8ruv0uH1kJ4gMfOglpVhFZn1kMdaHSFORzp0W7sqbq8bj3
	 9kBPW5uALaRpTcITOVzMo2ZvhX/3gGxbulA4f8UvLjv8RlOvtcawqEbNIiE3gZTKfmdzt
	 oWR9L1IDA0EjlLfgcnEOF6oDSAOIe3timjuCWOyDiXy69F1/dK6Ff6thGBsZAnwEoC/c9
	 iurqMWC8RNOnhn2bBSVTnyJ58GUA2caR36jcg4Ub8K7Ae8ryePcCIK3VwEN6GZNLOaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=RLlpDYiz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B29B606A31C
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 00:22:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B29B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=RLlpDYiz
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b315dd057bso59144687b3.1
        for <linux-crypto@vger.kernel.org>; Sun, 29 Nov 2026 16:22:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795998151; cv=none;
        d=google.com; s=arc-20260327;
        b=TznrNRYKp88j2XfbyPb9hZkgOvBG5sPpAxsPQlhUcUJpNqux/UUIS+jye7dZto0E9V
         fJXRA/tIj0wAIwtiWZ+y8kUoHbkx27gTJzHcZaZooBD/nBJ5Jg6t0MIAlLeUxD90mu9n
         pz3xmsJoNMuggkCyjk634k7Z0//KQPN7pt09YTOM91sT09yFLziyk+Sn8Sj9AJWF1eeY
         px5fbdivNos0YyoA1l7rC2VMdX2n0cFM3b/ppyL6gNlwt2SKM2HWIIXQSmAc2FEdDrrv
         HJCYD/ymC+oIeaLw+be2cVp1QQLXeNP9HguF6x0rAJC0E5HKY1EToCoz+l3HtsZaQe7s
         W9Vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        fh=uM2/6FMRVf1y62U0ji5fflpXrYZhcgcsSd2fPk05TPU=;
        b=JHAYLV/U5BtRLMxbmnercGy/wik737yEpA06c4Ed957YmXbzEueWtp36kEIg/iFRsx
         uXJ77ADiOVirqhzku0Miw/HDO0hO+3E38eQ3BdVJPmWFh7H3fJ6zYusRaeXfpUL1qQGo
         vsKnkYOY96NkA585Aw8WMqjK5fwQ18bUWlAvKOTXtcSZKGMY+9I5gwlD/arDU9nM/Vl/
         QkYJhJA/7XYycsx2O90dAo+jMHs9+SRe5ZcG2ZFYu2IAQo0IqJQowBYRTRugJI+rOwEd
         k4Pk3/J+tttfAhEZF+sgJNNkzTHxkX3ZgXuyrb4KWZKKRVZ+DDXZdj2/o+uGdsKGZ+jC
         MgCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795998151; x=1796602951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        b=RLlpDYiz0Cs/n80HJ3/yc/bOtUoHxhj6C245Q9T8muDmb/9pphPxdUPHXl2Ct6ugyj
         8GvKZBho2vD67Up0NNuHrmEKE6yegJjuZd/b5bUzp7z+0ZuXolOdC5JaTQRp4NRT+ph6
         snceJuqTvbwWrTrEO5SMblGjs7jenJd3ei73g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998151; x=1796602951;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Mgb/G32A99kw7XmH8wMJ7pucwyB3c+3Z9Q1QsqGZh7s=;
        b=oDSz0KFky9J0oPGOjDaV7GXYusilUhE7Jb/TXuU5B98LpzGuyPXlXEZBTMhabb/98w
         tVhaVtdz8nqzXwiVJUmFK47FFVY8dFGeVXMftX6tPFwqIcU/3Gzwi17Hz52vjcGw0cH8
         csIO8v5RJ68BXoEpEMVoKJkZKGEpRNgR//RBXMkkD8ceSujnl2Hw0UpkyUS4V0mgslr6
         oQiuXWRviPQOjb1yb0WxhnEly0iud/3E8Ou6gN5m7gjrvLA7izKDJKUrnVsw6PYwhJWr
         qswyPY4dtbJw/vDDCPRqJ4GsNcwcxDT0IUc6DlxlO89jRCyWcsQAn6kuvKsmsSQbhut1
         DC2Q==
X-Forwarded-Encrypted: i=1; AL+hErFO2KbA622EnQzza4xHDEcYJsto2ITtX3FkLqHvlY8yHiw8av+Y90DTemjP+4r6jvKDgAgmFmPzsZJensQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FHyGUH2M7zbJmneclO0w7lYJEOX/9Gr9xw5hy9r6xeUKV6sH9
	Fbpjz2CmAxMcqQNEtFLNb8VHETFPwUPrTJKT/Fwpua+8Og0GVVoSTuitQfH8bbft3GapNKsF4Mn
	jPflDXJpx5aZVwVM+q2TncbtEWfnuzMlZNlDlc/om7iEOdOmzIvA5ysY=
X-Gm-Gg: AZFdTZcnH8ywFY1p+NxnmG73a5ZzF4yq+OV8Sc81Qqfbz/nhOn1BNV30EG3DbDIPr7a
	WhzpCp61UttFYM9Ie/bex4sl3NvXwZ/dqJ2qD0TpFo20mjX1yadJJZ/w2mOMU/QVGMMClxd6b6d
	VSHn6H5dA57l9NAHx6ExOSbgDM50bZIOIUHJfpPRrKTmOjO0/5aGMB/yxNDiKzNGS2P33NJwTEY
	sAcpKHYjUHRBi+aBQ9D60zHf39ZVjHg1cpIGDapqSypKuyRtOwVazag7VANcOJ4r6bq8vNOOns2
	ZBCiwput48qpebwQgXIal4o9juOFhGfU9YfueFy3dnlJHjfAw9YtaVua5DSUqXH80dM1XKB0JPo
	9dL/Mh0WRjd5lrvaFRQc4Bj2lylf+ulrvCyOgtbRQh4m1XJ7KGW8Ep+ErCywvdccoIbbLBbgKLS
	I9dwfQ8Sy2+K4mdFhhZMaoGa8Vob0RcXMFCILZr1W0jF3YbqnD8IKr0YPtjcxMovoQ5gJhgTp5L
	RGHli6ILvJWcouhLrzaQ2SFEuW4U0l1l/UX
X-Received: by 2002:a05:690c:63c6:b0:8b4:cc9d:967d with SMTP id
 00721157ae682-8b520513e7fmr132472387b3.59.1795998151540; Sun, 29 Nov 2026
 16:22:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 16:22:30 -0800
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261129223818.GA2118@sol>
References: <20261128-nx-612-v1-1-7610a67512f3@certik.com> <2026-11-28-1-daily-reply-0015@kernel.org>
 <CAFaZ9epBAggphEZeRKXcFxPdtFaDP720czVTi3+R_=33XQ2QBA@mail.gmail.com> <20261129223818.GA2118@sol>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 16:22:30 -0800
X-Gm-Features: Aa3M54rCU8dAN974gBxF6rdEMZrUfaCbDcNgkX7P5nNixF7vHxYo-E6M_EoPRao
Message-ID: <CAFaZ9eqHrMKeiN4tFe5vxduJtHZ-_gAwC6VO30ONVSD-TNzqbw@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] crypto: nx - fix nx_crypto_ctx_exit argument
To: Eric Biggers <ebiggers@kernel.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>, Sam James <sam@gentoo.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, leitao@debian.org, 
	Nayna Jain <nayna@linux.ibm.com>, Paulo Flabiano Smorigo <pfsmorigo@gmail.com>, linux-crypto@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 10:38:18 PM +0000, Eric Biggers wrote:
> Acked-by: Eric Biggers <ebiggers@kernel.org>

Thanks Eric, really appreciate the quick ack! Sasha, I think that's
everything you needed to queue the 6.12.y backport.

Thanks,
Dickson


On Sun, 29 Nov 2026 14:38:18 -0800, Eric Biggers <ebiggers@kernel.org> wrote:
> On Sun, Nov 29, 2026 at 08:03:36PM +0000, Dickson Wu wrote:
> > On Sun, Nov 29, 2026 at 06:59:42PM +0000, Sasha Levin wrote:
> > > This is an adapted backport of 4e67f504ee9d ("crypto: nx - fix
> > > nx_crypto_ctx_exit argument") rather than the upstream diff: only
> > > nx_crypto_ctx_skcipher_exit() changes. Could you get an ack from the
> > > crypto/nx folks (Herbert, Eric or Breno) on the adapted version first?
> >
> > Sure, thanks Sasha.
> >
> > Herbert, Eric, Breno: could one of you take a look at the 6.12.y
> > version above? 6.12 predates 9420e628e7d8, so the shash exit path that
> > the upstream fix changes isn't there and only the skcipher half
> > applies. It's a one-line change: nx_crypto_ctx_skcipher_exit() passes
> > crypto_skcipher_tfm(tfm) instead of crypto_skcipher_ctx(tfm), so
> > nx_crypto_ctx_exit() gets the crypto_tfm it expects. It's build-tested
> > only, since I don't have NX hardware.
> >
> > An Acked-by from one of you would let Sasha queue it.
> >
> > Thanks,
> > Dickson
>
> Acked-by: Eric Biggers <ebiggers@kernel.org>
>
> - Eric

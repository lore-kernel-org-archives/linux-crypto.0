Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798291448;
	b=HmcOwffEDRDwWBpsqsJaifvoN/TmFfln9++Rhx7QBBEd/8heBWb9rB7lhDQPFZJ9Peaq
	 lHpZYpRhUkhkUvIWSfMVncr/OeLqLFqRuCWrwJ1JcSD+/bPLpqIzhsILsRqNMP+XTZQui
	 /4L9HLog8/bRqvvK3v8jCVcu//v0F6rLxeNuI0mgvMf0OJqK7F4dvQRK9hPBpsjQcgMyB
	 KUHzIVJuGPnhSr6YzaJTJgW2uOcy6bcFnOVrktoJhSgIqDk/CjPJ2EZULzzX0kyCs5Zmg
	 KhptlcgxpG1l0pFCHanXsjidpAw6pzel3QMym44iV9vvOyInsgar/hOMAdEXPx/xrsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
	b=YQWSRacxiH2ICQEb2yjKZEpyLcPt/TJfMWGi5zpQ1RUoAVOLZLYfW3aYp79jSeo5S3X5
	 WOsungChNgDOMSmCy++qNqZTjiRDTEao6JMCNNdZ6d6ALNWnaplIE6B9URt/C+ZJpIGyM
	 c5qL+M6sB5/QX+Kg6W/3XK3hBgZgig09FA6mXmGNDjXVgBbuPGUN1XmCg66do7Vkd9/e9
	 L1wX1XBxf/3TmY3L+9x7r/Nbwn52Zg4m2DWK9ZgS6ZhTiAoojjmmsFr9yiCERyNzo6Td1
	 lHFaJikI2AaAB7npbH+b/Hb0vKEWyjO5KtqVT+N+NrROf7G8yoXk4ehDbkyaQ712qFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zx2c4.com;
	spf=pass smtp.mailfrom=zx2c4.com;
	dkim=pass header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=YEWdDT49;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580E2606A31F
	for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 13:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 580E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zx2c4.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zx2c4.com header.i=@zx2c4.com header.a=rsa-sha256 header.s=20261015.g header.b=YEWdDT49
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so529433566b.3
        for <linux-crypto@vger.kernel.org>; Sat, 26 Dec 2026 05:24:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798291440; cv=none;
        d=google.com; s=arc-20260327;
        b=YS24zustYywfvEJ/4JMPyUcaL9uIQyoeM45iqeAkZuipiIbVqsTY2zigJckdRpiXiW
         0eoghbstPyuHBMRhhV3Y7USos+N9PmzMO2BS+mRFigR81ho5tiPDgGLnM8l+10R5pHcg
         VsrGMVGCqISwI3sMfnazFwE4BBA/5Zeu3u2KQvSREIhjAVsyDKznFDIXHBnkPLpPGJTt
         pY0gE0W2o+Gh4ntO1S3z+w9aYQS7fLIvN1qaXLe7vcBCLZZh+3dN4wCRQbbXH0cc2GeW
         W/af2p/eI4shLIQxMB8pDcxUXsUv4IZ0cmyVKBMdMRkFXK2/lhFQELn9I0/j5u8Knk2h
         coMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
        fh=gw8XHS3pKBZmt2zEmk796ag6JJPMKveX0b2fSW73qp8=;
        b=D/S0MeHV6uLPvHu0Hr4gkmzjlDIuRbcjA8S7d2Q/8C4TjgPwS48oQ2RHRDJmuJTRJq
         O9ZY57KPogiS+pdn+2hZxJkQDnQhhXPcGX8tERR0VLfRHpkj/159bJHsLL72RyLdKBnC
         59DDYcEAxbNWWJPCQK9I/CkS+k4UjLi/KR/t5L7iLm6O+lzleIkA3QsNNfISohRdXy/p
         FaNkWvUov6dFD57ASpa5iOCyrm+VqbIr2F4Wrlf0Ijc/cw2AkajcAUqaeQAQ5TKVy/fI
         bRSxqexSS+g6FAe6xqOOpwNU1J68PTtBjXUcOQBeOIk1CEDzV+CtwBK/nM1j0GrSM281
         1RIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=zx2c4.com; s=20261015.g; t=1798291440; x=1798896240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
        b=YEWdDT49UCkwcqaBcPaGu02AS6lfkv0Ovk+PHniJf+zmLrRswh96oYrr/Rp7a4lTTd
         RtZrZKCB9D7i4LDAAjr5THfBDCcHB9jn4bmC41pjIkVKlr6qvI6TfSpzG7kgO301z+om
         zXA1WlLcFKKdNQdAYYh0ZLsZ3B3OYFaMNBHQPBIlgzDEppbqDjz6/Q1hpT//NOEcfnzC
         fUGRVzBSjI86p6YRiFCheEbKm11tuCGDdftX++Q0OZXiBkr7VDitnrTwXQJkSFU3P8d8
         E8WZvgme+LTAPgTZ7MpEI1pvWWY+U+fmGOm8psy0NN43dP6dcnXRL0d4XFLox3cl/SGW
         APiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291440; x=1798896240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+VH+Ot+3S5QxRGDeFgfXSXba3g7719cPv89Fj9TRfg=;
        b=Veif8P0tIl6w9KjtB5G81Lie8ymorGCv1TV853Lx8Tw5RW2xJAD7CYLSlXCOWx73cD
         jKPPJ/8hBji9KWGCHaT/U3Tlv40R6WwA1mmzsDtmZK9Lg3wWe3YF4AiWSpWPMFXGqDdJ
         MES/HOyZqu4Lkbu+UeMMxS0HIOshvf+KeNdkL356YdBTtNE8O4mIoBDt76mNC/I3D5H9
         us10wKZjlkrWBK9yuXaellhuutMy+wf61aALASM/2JAWJvrbxP8M94vO/S/hymoLQRAS
         bF8GK4PfNQT2sFOR0yu/E4+Iht3mexL36mL7zUMK9R1aux2aTtXOuFMrHFism/RkK+DX
         QdYA==
X-Gm-Message-State: AB4q+uEc2TWue/HRoif2jjJi/dQMGyMdxJx8rZ0WF6wByJ9h0ykl8uMC
	Nn1wrEB+mcc9p974MhfMQXkFKrKrskCYnizdJPMKXpO9azYtVzvsJ9YGgEdymRpS4oLTNS25vef
	khCpQ/GTQ5sJfQHNu6xc5tprY0fKSZvUilbhHLScAs0vkBRAP3XxZk2RNQvw=
X-Gm-Gg: AZFdTZd3XytOEM4B8qQvm1BOjluvuWPir05DAFKyojtM83DQ/5GYnEKeVUsg9x/zU5j
	9LbYHf5njGCgs8jY4hmVygWYHT8cffiMXvUA5B2Vin8DuOUVoB0SwGrks9QxgdQEabmVIKhFbbo
	BwY0fpD5LKJIiZQjrVX5RlYsxDbwPT0EtuLZGgwbm4IND98foXEmSiaEUoe0LnOqrBx9fzQBQun
	UZnm/jt4ypGLWWtfq2Qi2Trz9YUcZyG10LWoWd3o107oRRLMEkUqiuFt4m5tCcxbJe54as9+0xM
	pFQDHmxEoOFyajprhylagB05s8P0n6uHeNgYclCWGj1koN4g9n+CgLc7zRPGPc7f/aeR8iWKfO9
	bdD5ZaKDiFuT/8K6LItwxrvbEmq1a5QTEZqo2mPvdk2vSrqPzpZBPA11Z8u9bAQ3tIawrnk3dKU
	EqFGWxiyVXv2sB2NPY0atTJ6KGMl8b9LkpGYklTbGOoYYGJogFfrXUIeSA0nvm+hK2qWkiLcg=
X-Received: by 2002:a17:907:3f1b:b0:c55:9597:ce0 with SMTP id
 a640c23a62f3a-c59ea7ef535mr928143966b.12.1798291439984; Sat, 26 Dec 2026
 05:23:59 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260525184403.101818-1-ebiggers@kernel.org> <20260525184403.101818-2-ebiggers@kernel.org>
In-Reply-To: <20260525184403.101818-2-ebiggers@kernel.org>
From: "Jason A. Donenfeld" <jason@zx2c4.com>
Date: Sat, 26 Dec 2026 14:23:49 +0100
X-Gm-Features: Aa3M54qQ-ySOtVr1Lu-jEyrEBgjCKZP_14OflzCmO9jSMsIUVakGXHlaTnCHV28
Message-ID: <CAHmME9oit+i61W3tJpWL9VZ04i9kz=xLBJMLLBvHdX1M2pFNuQ@mail.gmail.com>
Subject: Re: [PATCH 1/5] lib/crypto: mlkem: Add ML-KEM-768 and ML-KEM-1024 support
To: Eric Biggers <ebiggers@kernel.org>, Ard Biesheuvel <ardb@kernel.org>
Cc: linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Eric,

On Mon, May 25, 2026 at 8:46=E2=80=AFPM Eric Biggers <ebiggers@kernel.org> =
wrote:
> ML-KEM is a "post-quantum" key encapsulation mechanism that is specified
> in FIPS 203 and is based on CRYSTALS-Kyber.

Thanks for this implementation. I've been working with it, and in
general it seems pretty clean and nice. When it's merging time for my
stuff, I suppose we'll coordinate merging this too.

It looks like this implementation is pretty close to the specification
documents. It's rather nice in that sense -- algorithm-by-algorithm,
easy to follow, etc. I was wondering about the performance side of
things, whether you've compared to this to other implementations, and
whether you've investigated optimized implementations yet. Are there
other representations that make it possible to implement this more
efficiently? And so forth. If not, I'll probably look into that sooner
or later.

Also, it looks like this requires heap memory to run. This seems
likely pretty unavoidable, or only avoidable at a cost we wouldn't
want to pay. So we have three options for this:

- kmalloc_obj - what you've chosen now
- kmem_cache
- percpu pre-allocated

Do you have any thoughts on that decision? I may wind up doing
something similar for my super optimized IFMA P-521 implementation
I've been working on, so I figure it's good to talk about this so that
things are done uniformly.

Jason
